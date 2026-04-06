#!/bin/sh

# Run Playwright tests
if [ -n "$BITBUCKET_PR_ID" ]; then
  echo "Run chosen critical Playwright tests for pull requests"
  ddev exec -d /var/www/html/tests/playwright env ENV=local SUITE=critical ENV_LOCAL_URL=http://${DDEV_NAME}.ddev.site PLAYWRIGHT_HTML_OPEN=never pnpm exec playwright test tests/critical/homepage-validation.spec.ts --grep 'AC4: Main content area is present'
else
  echo "Run minimal Playwright tests on commit"
  ddev exec -d /var/www/html/tests/playwright env ENV=local SUITE=critical ENV_LOCAL_URL=http://${DDEV_NAME}.ddev.site PLAYWRIGHT_HTML_OPEN=never pnpm exec playwright test tests/critical/homepage-validation.spec.ts --grep 'AC1: Homepage loads without errors'
fi
