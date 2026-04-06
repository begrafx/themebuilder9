#!/bin/sh

cd "$PROJECT_DIR"
# Drupal coding standards test on custom development
echo "Drupal Coding Standards"
PHPCS=$(./tests/code-sniffer.sh ${DOCROOT} | tee /dev/stderr)
PHPCS_SUMMARY="$(printf '%s\n' "${PHPCS}" | grep 'ERROR' || true)"
if [ -n "${PHPCS_SUMMARY}" ]; then
  slackcli -h ${SLACK_CHANNEL} -e ":lock:" -m "https://bitbucket.org/mediacurrent/${BITBUCKET_REPO_SLUG}/addon/pipelines/home#!/results/$BITBUCKET_BUILD_NUMBER - ${BITBUCKET_BRANCH} - code sniffer \`\`\`Please correct PHPCS errors\`\`\`"
  exit 1
fi