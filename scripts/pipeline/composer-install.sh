#!/bin/sh

cd $PROJECT_DIR
composer validate --no-check-all --no-check-publish
composer --verbose install
(test ! -z $(ls -A config/config.yml 2>/dev/null) || composer robo project:init ${DDEV_NAME}.ddev.site)
(test ! -z "$(ls -A tests/playwright 2>/dev/null)" || rsync -avz vendor/mediacurrent/ci-tests/tests/playwright tests/)