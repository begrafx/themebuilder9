#!/bin/sh

echo "DDEV Setup"

ddev config global --instrumentation-opt-in=false
ddev --version
if [ ! -f .ddev/config.yaml ]; then
  ddev config --project-type=drupal11 --docroot=${DOCROOT} --project-name=${DDEV_NAME} --php-version=${PHP_VERSION}
fi
ddev config --web-environment-add="ACQUIA_API_KEY=$ACQUIA_API_KEY"
ddev config --web-environment-add="ACQUIA_API_SECRET=$ACQUIA_API_SECRET"
ddev config --web-environment-add="PLAYWRIGHT_BROWSERS_PATH=/mnt/ddev-global-cache/playwright-browsers"
# Ensure BITBUCKET_SSH_KEY_FILE available inside DDEV (only if key exists in CI image)
mkdir -p ${PROJECT_DIR}/.ddev/homeadditions/.ssh/
if [ -f /home/ddev/.ssh/id_pipelines ]; then
  cp /home/ddev/.ssh/id_pipelines ${PROJECT_DIR}/.ddev/homeadditions/.ssh/
fi
mkdir -p "$PROJECT_DIR/.ddev/ci-cache" "$PROJECT_DIR/.ddev/ci-db" "$PROJECT_DIR/.ddev/ci-mutagen"
for vol_spec in "ddev-global-cache:$PROJECT_DIR/.ddev/ci-cache" "${DDEV_NAME}-mariadb:$PROJECT_DIR/.ddev/ci-db" "${DDEV_NAME}_project_mutagen:$PROJECT_DIR/.ddev/ci-mutagen"; do
  name="${vol_spec%%:*}"
  device="${vol_spec#*:}"
  if ! docker volume inspect "$name" >/dev/null 2>&1; then
    echo "Creating volume $name..."
    docker volume create --driver local --opt type=none --opt device="$device" --opt o=bind "$name"
  else
    echo "Volume $name already exists, skipping."
  fi
done
