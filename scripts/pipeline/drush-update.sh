#!/bin/sh

# Drush db update or deploy
(test -z $(ls -A ./config/sync/*.yml 2>/dev/null) || ddev drush deploy)
(test ! -z $(ls -A ./config/sync/*.yml 2>/dev/null) || ddev drush updb)

ddev drush status