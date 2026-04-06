#!/bin/sh

cd $PROJECT_DIR

# DDEV setup
sh ./scripts/pipeline/ddev-build.sh

# Drush db update or deploy
sh ./scripts/pipeline/drush-update.sh
