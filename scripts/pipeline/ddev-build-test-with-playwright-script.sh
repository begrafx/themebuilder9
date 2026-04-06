#!/bin/sh

cd $PROJECT_DIR

# DDEV setup
sh ./scripts/pipeline/ddev-build-test-script.sh

# Run Playwright
sh ./scripts/pipeline/playwright-step-preamble.sh
sh ./scripts/pipeline/playwright-run.sh