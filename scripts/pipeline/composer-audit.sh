#!/bin/sh

cd "$PROJECT_DIR"
echo "Auditing composer packages for security vulnerabilities"
COMPOSER_AUDIT="$(composer audit --format=json | tee /dev/stderr)"
ADVISORY_COUNT=$(echo "${COMPOSER_AUDIT}" | jq -r '.advisories | keys | length')
# If security advisories were detected, send them to Slack.
if [ "${ADVISORY_COUNT:-0}" -gt 0 ]; then
  FORMATTED="$(echo "${COMPOSER_AUDIT}" \
    | jq -r '["Package", "Advisories"], (.advisories | to_entries | map([ .key, (.value|length) ]) | .[]) | @tsv' \
    | awk -F'\t' '{printf "%-50s %s\n", $1, $2}')"
  printf '%s\n' "$FORMATTED"
  RESULTS_URL="${BITBUCKET_GIT_HTTP_ORIGIN}/pipelines/results/${BITBUCKET_BUILD_NUMBER}/steps/${BITBUCKET_STEP_UUID}#line=6-1"
  printf '%s\n' "$RESULTS_URL"
  bash ./vendor/mediacurrent/ci-scripts/scripts/pipeline/slack.sh \
    --message ":warning: *Composer Audit*" \
    --message "Detected *${ADVISORY_COUNT}* security vulnerabilities." \
    "View the <${RESULTS_URL}|pipeline results> for more details about the reported advisories." \
    --code "${FORMATTED}"
  exit 1
fi