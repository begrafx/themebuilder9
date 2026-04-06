#!/bin/sh

echo "Copy workspace"
mkdir -p "$PROJECT_DIR"
rsync -a --exclude=project --stats ./ "${PROJECT_DIR}/"
