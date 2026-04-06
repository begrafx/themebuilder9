#!/bin/sh

echo "Prepare Playwright"

ddev exec -d /var/www/html/tests/playwright corepack enable pnpm
time ddev exec -d /var/www/html/tests/playwright pnpm install
# Install browser binaries and required Linux libraries for Playwright
time ddev exec -u root -d /var/www/html/tests/playwright pnpm exec playwright install-deps
time ddev exec -d /var/www/html/tests/playwright pnpm exec playwright install --only-shell