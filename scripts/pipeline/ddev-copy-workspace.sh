#!/bin/sh

# Pipeline script lines may run in separate shells, so exports from set-environment.sh are not inherited.
PROJECT_DIR="${PROJECT_DIR:-$(pwd)/project}"

echo "Copy workspace"
mkdir -p "$PROJECT_DIR"
rsync -a --exclude=project --stats ./ "${PROJECT_DIR}/"
