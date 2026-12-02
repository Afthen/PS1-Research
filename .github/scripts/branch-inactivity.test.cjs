'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const {
  median,
  interCommitGaps,
  deriveCadences,
  buildState,
  newlyStaleBranches,
  parseState,
  renderCommentBody,
  MIN_THRESHOLD_SECONDS,
  MAX_THRESHOLD_SECONDS,
} = require('./branch-inactivity.cjs');

function commitsAt(seconds) {
  return seconds.map((value, index) => ({
    sha: 'sha-' + index,
    commit: { committer: { date: new Date(value * 1000).toISOString() } },
  }));
}

test('median handles odd, even, unsorted, and empty inputs', () => {
  assert.equal(median([9, 1, 5]), 5);
  assert.equal(median([9, 1, 5, 3]), 4);
  assert.equal(median([]), null);
});

test('inter-commit gaps are chronological, positive, and limited to the latest 20', () => {
  const commits = commitsAt([50, 0, 10, 10, 20, 30]);
  assert.deepEqual(interCommitGaps(commits), [10, 10, 10, 20]);
  const many = commitsAt(Array.from({ length: 25 }, (_, i) => i * 10));
  assert.equal(interCommitGaps(many).length, 20);
  assert.equal(interCommitGaps(many)[0], 10);
});

test('branch threshold uses the median of its own recent gaps when sample is sufficient', () => {
  const cadences = deriveCadences([
    { branch: 'active', headSha: 'sha-5', commits: commitsAt([0, 10, 30, 60, 100, 150]) },
  ]);
  assert.equal(cadences[0].medianSeconds, 30);
  assert.equal(cadences[0].thresholdSeconds, MIN_THRESHOLD_SECONDS);
  assert.equal(cadences[0].source, 'branch-median');
  assert.equal(cadences[0].sampleSize, 5);
});

test('branch median above the floor becomes the actual quiet threshold', () => {
  const cadences = deriveCadences([
    { branch: 'slower', headSha: 'sha-5', commits: commitsAt([0, 300, 600, 900, 1200, 1500]) },
  ]);
  assert.equal(cadences[0].medianSeconds, 300);
  assert.equal(cadences[0].thresholdSeconds, 300);
});

test('sparse branch falls back to the median of eligible branch medians', () => {
  const cadences = deriveCadences([
    { branch: 'eligible-a', headSha: 'a5', commits: commitsAt([0, 60, 120, 180, 240, 300]) },
    { branch: 'eligible-b', headSha: 'b5', commits: commitsAt([0, 120, 240, 360, 480, 600]) },
    { branch: 'sparse', headSha: 's1', commits: commitsAt([0, 10, 20]) },
  ]);
  const sparse = cadences.find(item => item.branch === 'sparse');
  assert.equal(sparse.source, 'repository-median');
  assert.equal(sparse.thresholdSeconds, MIN_THRESHOLD_SECONDS);
  assert.equal(sparse.referenceMedianSeconds, 90);
});

test('all-sparse repository uses the two-minute default', () => {
  const cadences = deriveCadences([
    { branch: 'one', headSha: 'a', commits: commitsAt([0, 30]) },
    { branch: 'two', headSha: 'b', commits: commitsAt([0]) },
  ]);
  assert.ok(cadences.every(item => item.thresholdSeconds === MIN_THRESHOLD_SECONDS));
  assert.ok(cadences.every(item => item.source === 'default'));
});

test('threshold is capped to keep push-triggered waits below the Actions job limit', () => {
  const cadences = deriveCadences([
    { branch: 'slow', headSha: 'sha-5', commits: commitsAt([0, 40000, 80000, 120000, 160000, 200000]) },
  ]);
  assert.equal(cadences[0].thresholdSeconds, MAX_THRESHOLD_SECONDS);
});

test('head state preserves first-seen time and resets it for a new head', () => {
  const cadence = [{ branch: 'feature', headSha: 'new-sha', commitDate: '2026-12-02T00:00:00.000Z', thresholdSeconds: 120, medianSeconds: 90, referenceMedianSeconds: 90, sampleSize: 10, source: 'branch-median' }];
  const prior = { version: 1, heads: { feature: { sha: 'old-sha', firstSeenAt: '2026-12-01T00:00:00.000Z' } }, stale: [] };
  const now = Date.parse('2026-12-02T01:00:00.000Z');
  const pushed = buildState(cadence, prior, { now, pushedRef: 'refs/heads/feature', pushedSha: 'new-sha', pushStartedAt: '2026-12-02T00:59:00.000Z' });
  assert.equal(pushed.heads.feature.firstSeenAt, '2026-12-02T00:59:00.000Z');
  const scheduled = buildState(cadence, prior, { now });
  assert.equal(scheduled.heads.feature.firstSeenAt, '2026-12-02T01:00:00.000Z');
  const sameHead = buildState([{ ...cadence[0], headSha: 'old-sha' }], prior, { now });
  assert.equal(sameHead.heads.feature.firstSeenAt, '2026-12-01T00:00:00.000Z');
});

test('new stale detection is keyed by branch and head SHA', () => {
  const oldState = { stale: [{ branch: 'feature', sha: 'old-sha' }] };
  const newState = { stale: [{ branch: 'feature', sha: 'old-sha' }, { branch: 'main', sha: 'main-sha' }] };
  assert.deepEqual(newlyStaleBranches(oldState, newState), [{ branch: 'main', sha: 'main-sha' }]);
});

test('rolling comment stores state and only adds mention when requested', () => {
  const state = { version: 1, heads: { feature: { sha: 'abc1234', firstSeenAt: '2026-12-02T00:00:00.000Z', thresholdSeconds: 120, medianSeconds: 90, referenceMedianSeconds: 90, sampleSize: 8, source: 'branch-median' } }, stale: [{ branch: 'feature', sha: 'abc1234' }] };
  const cadences = [{ branch: 'feature', commitDate: '2026-12-02T00:00:00.000Z' }];
  const body = renderCommentBody({ owner: 'Afthen', repo: 'PS1-Research', state, cadences, notify: true });
  assert.match(body, /^@Afthen/);
  assert.match(body, /branch-inactivity:rolling/);
  assert.deepEqual(parseState(body), state);
  const silent = renderCommentBody({ owner: 'Afthen', repo: 'PS1-Research', state, cadences, notify: false });
  assert.doesNotMatch(silent, /@Afthen/, 'silent rolling-comment body must contain no owner mention anywhere');
});

test('new stale alert edits the existing rolling comment and re-adds the mention', async () => {
  const commits = commitsAt([0, 60, 120, 180, 240, 300]);
  commits[commits.length - 1].sha = 'head-sha';
  const branch = { name: 'feature', commit: { sha: 'head-sha' } };
  const existingComment = { id: 77, user: { login: 'github-actions[bot]' }, body: '@Afthen — old alert\n\n[BRANCH IDLE ALERT]' };
  const updates = [];
  const github = {
    rest: {
      repos: {
        listBranches: async () => ({ data: [branch] }),
        listCommits: async () => ({ data: commits }),
      },
      issues: {
        listComments: async () => ({ data: [existingComment] }),
        updateComment: async args => { updates.push(args.body); return { data: { id: 77 } }; },
        createComment: async () => { throw new Error('Expected existing comment to be reused'); },
      },
    },
    paginate: async fn => {
      if (fn === github.rest.repos.listBranches) return [branch];
      if (fn === github.rest.issues.listComments) return [existingComment];
      throw new Error('Unexpected pagination target');
    },
  };
  const context = { repo: { owner: 'Afthen', repo: 'PS1-Research' }, log: () => {} };
  const result = await require('./branch-inactivity.cjs').scanAndUpdate({
    github,
    context,
    now: Date.parse('2026-12-02T00:00:00.000Z'),
  });
  assert.equal(result.notified, true);
  assert.equal(updates.length, 2);
  assert.doesNotMatch(updates[0], /@Afthen/, 'first edit must remove every occurrence of the owner mention before re-adding it');
  assert.match(updates[1], /^@Afthen/);
  assert.match(updates[1], /branch-inactivity:rolling/);
  assert.match(updates[1], /Quiet window started/);
});