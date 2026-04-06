#!/bin/sh

cd $PROJECT_DIR

# DDEV setup
sh ./scripts/pipeline/ddev-setup.sh
sh ./scripts/pipeline/ddev-start.sh
