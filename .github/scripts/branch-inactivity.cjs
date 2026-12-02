'use strict';

const MAX_GAPS = 20;
const MIN_GAPS = 5;
const HISTORY_COMMITS = MAX_GAPS + 1;
const MIN_THRESHOLD_SECONDS = 120;
const MAX_THRESHOLD_SECONDS = 5 * 60 * 60;
const ISSUE_NUMBER = 23;
const ROLLING_MARKER = '<!-- branch-inactivity:rolling -->';
const STATE_PREFIX = '<!-- branch-inactivity-state:';

function median(values) {
  const sorted = values.filter(Number.isFinite).slice().sort((a, b) => a - b);
  if (!sorted.length) return null;
  const middle = Math.floor(sorted.length / 2);
  return sorted.length % 2 ? sorted[middle] : (sorted[middle - 1] + sorted[middle]) / 2;
}

function commitTimestamps(commits) {
  return commits
    .map(commit => commit.commit?.committer?.date || commit.commit?.author?.date || commit.date)
    .map(value => Date.parse(value))
    .filter(Number.isFinite)
    .sort((a, b) => a - b);
}

function interCommitGaps(commits) {
  const timestamps = commitTimestamps(commits);
  const gaps = [];
  for (let i = 1; i < timestamps.length; i += 1) {
    const gap = (timestamps[i] - timestamps[i - 1]) / 1000;
    if (gap > 0) gaps.push(gap);
  }
  return gaps.slice(-MAX_GAPS);
}

function clampThreshold(value) {
  return Math.max(MIN_THRESHOLD_SECONDS, Math.min(MAX_THRESHOLD_SECONDS, Math.round(value)));
}

function deriveCadences(histories) {
  const rows = histories.map(history => {
    const commits = history.commits || [];
    const gaps = interCommitGaps(commits);
    const timestamps = commitTimestamps(commits);
    const headCommit = commits.find(commit => commit.sha === history.headSha) || commits[0];
    const commitDate = headCommit?.commit?.committer?.date || headCommit?.commit?.author?.date || (timestamps.length ? new Date(timestamps[timestamps.length - 1]).toISOString() : null);
    return {
      branch: history.branch,
      headSha: history.headSha || headCommit?.sha || null,
      commitDate,
      medianSeconds: median(gaps),
      sampleSize: gaps.length,
    };
  });

  const eligibleMedians = rows
    .filter(row => row.sampleSize >= MIN_GAPS && row.medianSeconds !== null)
    .map(row => row.medianSeconds);
  const repositoryMedian = median(eligibleMedians);

  return rows.map(row => {
    const hasBranchSample = row.sampleSize >= MIN_GAPS && row.medianSeconds !== null;
    const referenceMedianSeconds = hasBranchSample ? row.medianSeconds : (repositoryMedian ?? MIN_THRESHOLD_SECONDS);
    return {
      branch: row.branch,
      headSha: row.headSha,
      commitDate: row.commitDate,
      medianSeconds: row.medianSeconds,
      referenceMedianSeconds,
      sampleSize: row.sampleSize,
      thresholdSeconds: clampThreshold(referenceMedianSeconds),
      source: hasBranchSample ? 'branch-median' : (repositoryMedian === null ? 'default' : 'repository-median'),
    };
  });
}

function normalizeBranchRef(ref) {
  return String(ref || '').replace(/^refs\/heads\//, '');
}

function buildState(cadences, oldState, options = {}) {
  const now = options.now ?? Date.now();
  const pushedBranch = normalizeBranchRef(options.pushedRef);
  const pushedSha = options.pushedSha || null;
  const pushStartedAt = options.pushStartedAt || null;
  const hadPriorState = Boolean(oldState && oldState.version === 1 && oldState.heads);
  const oldHeads = hadPriorState ? oldState.heads : {};
  const heads = {};
  const stale = [];

  for (const cadence of cadences.slice().sort((a, b) => a.branch.localeCompare(b.branch))) {
    if (!cadence.headSha) continue;
    const previous = oldHeads[cadence.branch];
    let firstSeenAt;
    if (previous?.sha === cadence.headSha && Number.isFinite(Date.parse(previous.firstSeenAt))) {
      firstSeenAt = previous.firstSeenAt;
    } else if (cadence.branch === pushedBranch && cadence.headSha === pushedSha && pushStartedAt) {
      firstSeenAt = pushStartedAt;
    } else if (hadPriorState) {
      firstSeenAt = new Date(now).toISOString();
    } else {
      firstSeenAt = cadence.commitDate || new Date(now).toISOString();
    }

    const firstSeenEpoch = Date.parse(firstSeenAt);
    const idleSeconds = Number.isFinite(firstSeenEpoch) ? Math.max(0, (now - firstSeenEpoch) / 1000) : 0;
    const headState = {
      sha: cadence.headSha,
      firstSeenAt,
      thresholdSeconds: cadence.thresholdSeconds,
      medianSeconds: cadence.medianSeconds,
      referenceMedianSeconds: cadence.referenceMedianSeconds ?? cadence.medianSeconds,
      sampleSize: cadence.sampleSize,
      source: cadence.source,
    };
    heads[cadence.branch] = headState;

    if (idleSeconds >= cadence.thresholdSeconds) {
      stale.push({ branch: cadence.branch, sha: cadence.headSha });
    }
  }

  return { version: 1, heads, stale };
}

function newlyStaleBranches(oldState, newState) {
  const oldKeys = new Set((oldState?.stale || []).map(item => item.branch + '\u0000' + item.sha));
  return (newState.stale || []).filter(item => !oldKeys.has(item.branch + '\u0000' + item.sha));
}

function parseState(body) {
  if (!body) return null;
  const match = body.match(/<!-- branch-inactivity-state:([A-Za-z0-9+/=]+) -->/);
  if (!match) return null;
  try {
    const parsed = JSON.parse(Buffer.from(match[1], 'base64').toString('utf8'));
    return parsed?.version === 1 && parsed.heads && Array.isArray(parsed.stale) ? parsed : null;
  } catch {
    return null;
  }
}

function formatDuration(seconds) {
  if (seconds < 60) return String(Math.round(seconds)) + 's';
  if (seconds < 3600) return String(Math.round(seconds / 60)) + 'm';
  const hours = seconds / 3600;
  return String(Number.isInteger(hours) ? hours : hours.toFixed(1)) + 'h';
}

function escapeTable(value) {
  return String(value ?? '').replace(/\|/g, '\\|').replace(/\r?\n/g, ' ');
}

function renderCommentBody({ owner, repo, state, cadences, notify }) {
  const cadenceByBranch = new Map(cadences.map(item => [item.branch, item]));
  const lines = [];
  if (notify) lines.push('@' + owner, '');
  lines.push(
    '### Branch inactivity summary',
    '',
    'This single comment is updated in place; the notifier no longer creates a new comment for each alert.',
    '**Cadence rule:** median of up to ' + MAX_GAPS + ' recent positive inter-commit gaps per branch; minimum ' + formatDuration(MIN_THRESHOLD_SECONDS) + ', maximum ' + formatDuration(MAX_THRESHOLD_SECONDS) + '. Branches with fewer than ' + MIN_GAPS + ' gaps use the median of eligible branch medians; if no branch has enough history, the fallback is ' + formatDuration(MIN_THRESHOLD_SECONDS) + '.',
    '',
  );

  const staleItems = (state.stale || []).map(item => {
    const head = state.heads[item.branch];
    const cadence = cadenceByBranch.get(item.branch) || {};
    return { ...item, ...head, commitDate: cadence.commitDate || null };
  });

  if (!staleItems.length) {
    lines.push('No branches currently exceed their cadence-derived inactivity threshold.');
  } else {
    lines.push('| Branch | Latest commit | Commit timestamp (UTC) | Quiet window started (UTC) | Inactivity threshold | Cadence basis |');
    lines.push('|---|---|---|---|---:|---|');
    for (const item of staleItems) {
      let basis = '2m fallback';
      if (item.source === 'branch-median') {
        basis = 'branch median ' + Math.round(item.referenceMedianSeconds) + 's / ' + item.sampleSize + ' gaps';
      } else if (item.source === 'repository-median') {
        basis = 'repository median ' + Math.round(item.referenceMedianSeconds) + 's (branch sample ' + item.sampleSize + ')';
      }
      const commitLink = 'https://github.com/' + owner + '/' + repo + '/commit/' + item.sha;
      lines.push('| ' + escapeTable(item.branch) + ' | [' + String(item.sha).slice(0, 7) + '](' + commitLink + ') | ' + escapeTable(item.commitDate || 'unknown') + ' | ' + escapeTable(item.firstSeenAt || 'unknown') + ' | ' + formatDuration(item.thresholdSeconds) + ' | ' + escapeTable(basis) + ' |');
    }
  }

  lines.push(
    '',
    'The quiet timer starts when a new head is first observed (push event where available; otherwise the next scan). A fresh @' + owner + ' mention is added only when a branch/head newly crosses its threshold. Resolved branches are removed silently.',
    '',
    ROLLING_MARKER,
  );
  const encoded = Buffer.from(JSON.stringify(state), 'utf8').toString('base64');
  lines.push(STATE_PREFIX + encoded + ' -->');
  return lines.join('\n');
}

async function mapLimit(items, limit, worker) {
  const results = new Array(items.length);
  let next = 0;
  await Promise.all(Array.from({ length: Math.min(limit, items.length) }, async () => {
    while (true) {
      const index = next;
      next += 1;
      if (index >= items.length) return;
      results[index] = await worker(items[index]);
    }
  }));
  return results;
}

async function fetchBranchCadences(github, owner, repo) {
  const branches = await github.paginate(github.rest.repos.listBranches, { owner, repo, per_page: 100 });
  const histories = await mapLimit(branches, 8, async branch => {
    try {
      const response = await github.rest.repos.listCommits({ owner, repo, sha: branch.name, per_page: HISTORY_COMMITS });
      return { branch: branch.name, headSha: branch.commit?.sha || null, commits: response.data || [] };
    } catch (error) {
      if (error.status === 404 || error.status === 409) {
        return { branch: branch.name, headSha: branch.commit?.sha || null, commits: [] };
      }
      throw error;
    }
  });
  return deriveCadences(histories);
}

async function getThresholdForBranch({ github, context }) {
  const owner = context.repo.owner;
  const repo = context.repo.repo;
  const branch = normalizeBranchRef(context.ref);
  const cadences = await fetchBranchCadences(github, owner, repo);
  const result = cadences.find(item => item.branch === branch);
  return result || {
    branch,
    thresholdSeconds: MIN_THRESHOLD_SECONDS,
    medianSeconds: null,
    referenceMedianSeconds: MIN_THRESHOLD_SECONDS,
    sampleSize: 0,
    source: 'default',
  };
}

async function scanAndUpdate({ github, context, pushStartedAt, pushedRef, pushedSha, now = Date.now() }) {
  const owner = context.repo.owner;
  const repo = context.repo.repo;
  const cadences = await fetchBranchCadences(github, owner, repo);
  const comments = await github.paginate(github.rest.issues.listComments, {
    owner, repo, issue_number: ISSUE_NUMBER, per_page: 100,
  });
  const botComments = comments.filter(comment => comment.user?.login === 'github-actions[bot]');
  const marked = botComments.filter(comment => comment.body?.includes(ROLLING_MARKER));
  const fallback = botComments.filter(comment => comment.body?.includes('[BRANCH IDLE ALERT]'));
  const rollingComment = marked.at(-1) || fallback.at(-1) || null;
  const oldState = parseState(rollingComment?.body);
  const state = buildState(cadences, oldState, { now, pushStartedAt, pushedRef, pushedSha });
  const newAlerts = newlyStaleBranches(oldState, state);
  const stateChanged = JSON.stringify(state) !== JSON.stringify(oldState);

  if (!stateChanged && rollingComment) {
    coreLog('No branch-inactivity state change; existing rolling comment ' + rollingComment.id + ' retained.');
    return { changed: false, notified: false, staleCount: state.stale.length };
  }

  const bodyWithoutMention = renderCommentBody({ owner, repo, state, cadences, notify: false });
  const bodyWithMention = renderCommentBody({ owner, repo, state, cadences, notify: true });
  let commentId = rollingComment?.id || null;

  if (newAlerts.length > 0) {
    if (rollingComment) {
      if (rollingComment.body?.includes('@' + owner)) {
        await github.rest.issues.updateComment({ owner, repo, comment_id: rollingComment.id, body: bodyWithoutMention });
      }
      await github.rest.issues.updateComment({ owner, repo, comment_id: rollingComment.id, body: bodyWithMention });
    } else {
      const created = await github.rest.issues.createComment({ owner, repo, issue_number: ISSUE_NUMBER, body: bodyWithMention });
      commentId = created.data.id;
    }
  } else if (rollingComment) {
    await github.rest.issues.updateComment({ owner, repo, comment_id: rollingComment.id, body: bodyWithoutMention });
  } else if (state.stale.length > 0) {
    const created = await github.rest.issues.createComment({ owner, repo, issue_number: ISSUE_NUMBER, body: bodyWithMention });
    commentId = created.data.id;
  } else {
    coreLog('No stale branches and no existing rolling comment; nothing to publish.');
    return { changed: false, notified: false, staleCount: 0 };
  }

  coreLog('Updated rolling branch-inactivity comment ' + (commentId || rollingComment?.id) + '; stale branches: ' + state.stale.length + '; newly stale: ' + newAlerts.length + '.');
  return { changed: true, notified: newAlerts.length > 0, staleCount: state.stale.length, newAlerts };
}

function coreLog(message) {
  if (typeof console !== 'undefined' && console.info) console.info(message);
}

module.exports = {
  MAX_GAPS,
  MIN_GAPS,
  HISTORY_COMMITS,
  MIN_THRESHOLD_SECONDS,
  MAX_THRESHOLD_SECONDS,
  median,
  commitTimestamps,
  interCommitGaps,
  deriveCadences,
  normalizeBranchRef,
  buildState,
  newlyStaleBranches,
  parseState,
  renderCommentBody,
  fetchBranchCadences,
  getThresholdForBranch,
  scanAndUpdate,
};