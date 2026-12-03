#!/usr/bin/env bash
set -euo pipefail

stale_branches='[]'
mapfile -t branches < <(gh api --paginate "repos/${REPOSITORY}/branches" --jq '.[].name')

for branch in "${branches[@]}"; do
  encoded_branch="$(jq -rn --arg value "$branch" '$value | @uri')"
  branch_data="$(gh api "repos/${REPOSITORY}/branches/${encoded_branch}" 2>/dev/null || true)"
  [[ -z "$branch_data" ]] && continue

  head_sha="$(jq -r '.commit.sha' <<< "$branch_data")"
  commit_date="$(jq -r '.commit.commit.committer.date' <<< "$branch_data")"
  commit_history="$(gh api "repos/${REPOSITORY}/commits?sha=${encoded_branch}&per_page=30")"
  cadence="$(python scripts/branch_commit_cadence.py <<< "$commit_history")"
  threshold_seconds="$(jq -r '.median_seconds // empty' <<< "$cadence")"
  interval_count="$(jq -r '.interval_count' <<< "$cadence")"
  commit_count="$(jq -r '.commit_count' <<< "$cadence")"

  if [[ -z "$threshold_seconds" ]]; then
    echo "Insufficient commit history; no cadence threshold for $branch ($commit_count commits)."
    continue
  fi

  now="$(date -u +%s)"
  commit_epoch="$(date -u -d "$commit_date" +%s)"
  idle_seconds=$((now - commit_epoch))
  (( idle_seconds >= threshold_seconds )) || continue

  stale_branches="$(jq \
    --arg branch "$branch" \
    --arg head_sha "$head_sha" \
    --arg commit_date "$commit_date" \
    --argjson threshold_seconds "$threshold_seconds" \
    --argjson interval_count "$interval_count" \
    --argjson commit_count "$commit_count" \
    '. + [{branch: $branch, head_sha: $head_sha, commit_date: $commit_date, threshold_seconds: $threshold_seconds, interval_count: $interval_count, commit_count: $commit_count}]' \
    <<< "$stale_branches")"
  echo "Stale branch detected: $branch @ $head_sha (threshold ${threshold_seconds}s)."
done

comments_json="$(gh api --paginate "repos/${REPOSITORY}/issues/${ALERT_ISSUE}/comments?per_page=100" | jq -s 'add // []')"
sync_input="$(jq -n --argjson comments "$comments_json" --argjson branches "$stale_branches" '{comments: $comments, branches: $branches}')"
sync_plan="$(python scripts/branch_inactivity_comment.py <<< "$sync_input")"
comment_id="$(jq -r '.comment_id // empty' <<< "$sync_plan")"
should_write="$(jq -r '.should_write' <<< "$sync_plan")"
body="$(jq -r '.body' <<< "$sync_plan")"
stale_count="$(jq -r '.stale_branch_count' <<< "$sync_plan")"

if [[ "$should_write" == "true" ]]; then
  if [[ -n "$comment_id" ]]; then
    gh api --method PATCH "repos/${REPOSITORY}/issues/comments/${comment_id}" -f body="$body" >/dev/null
    echo "Updated the existing inactivity comment ${comment_id}; ${stale_count} branches currently exceed their limits."
  else
    gh api "repos/${REPOSITORY}/issues/${ALERT_ISSUE}/comments" -f body="$body" >/dev/null
    echo "Created the single inactivity comment; ${stale_count} branches currently exceed their limits."
  fi
else
  echo "No comment change needed; ${stale_count} branches currently exceed their limits."
fi
