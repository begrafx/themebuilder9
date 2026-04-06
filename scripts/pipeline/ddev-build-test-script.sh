#!/bin/sh

cd $PROJECT_DIR
# DDEV setup
sh ./scripts/pipeline/ddev-setup.sh
sh ./scripts/pipeline/ddev-start.sh
# Drush db update or deploy
(test -z $(ls -A ./config/sync/*.yml 2>/dev/null) || ddev drush deploy)
(test ! -z $(ls -A ./config/sync/*.yml 2>/dev/null) || ddev drush updb -y)
ddev drush status