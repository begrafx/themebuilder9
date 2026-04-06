#!/bin/sh

cd "$PROJECT_DIR"
echo "Drupal-check custom development for Drupal future readiness"
PHPSTAN="$(./vendor/mediacurrent/ci-tests/tests/drupal-check.sh ${DOCROOT} | tee /dev/stderr)"
PHPSTAN_SUMMARY="$(printf '%s\n' "${PHPSTAN}" | grep '\[ERROR\]' || true)"
if [ -n "${PHPSTAN_SUMMARY}" ]; then
  FILES="$(echo "${PHPSTAN}" | grep " Line " | awk '{ print $2 }' | sort -u || true)"
  PHPSTAN_SUMMARY=$(printf '%s across %d files:' "${PHPSTAN_SUMMARY%[:space:]*}" $(echo "${FILES}" | wc -l))
  bash ./vendor/mediacurrent/ci-scripts/scripts/pipeline/slack.sh \
    --message ":warning: *Drupal Check*" \
    --message "${PHPSTAN_SUMMARY}" \
    --code "${FILES}"
  exit 1
fi