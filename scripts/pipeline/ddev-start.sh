#!/bin/sh

echo "DDEV Start"

# Restore db snapshot if available
if [ -n "$(ls -A .ddev/db_snapshots 2>/dev/null)" ]; then
  ddev snapshot restore --latest
fi
# No db snapshot available just start DDEV
if [ -z "$(ls -A .ddev/db_snapshots 2>/dev/null)" ]; then
  ddev start
fi
# Install the site if no database exists
if [ -z "$(ls -A .ddev/db_snapshots 2>/dev/null)" ]; then
  # If DDEV_PROVIDER defined download and import database
  if [ ! -z "$DDEV_PROVIDER" ]; then
    if [ -f .ddev/homeadditions/.ssh/id_pipelines ]; then
      ddev . ssh-add ~/.ssh/id_pipelines
    fi
    ddev pull $DDEV_PROVIDER --skip-files -y
  else
    # If no DDEV_PROVIDER configured run a site install
    ddev . ./scripts/build.sh
  fi
fi
# If no database snapshots available create a snapshot
if [ -z "$(ls -A .ddev/db_snapshots 2>/dev/null)" ]; then
  ddev snapshot
fi
ddev describe
