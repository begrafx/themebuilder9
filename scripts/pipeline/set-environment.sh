#!/bin/sh

# If DDEV name is set, use that value
if [ -f .ddev/config.yaml ]; then
  DDEV_NAME=$(yq '.name' .ddev/config.yaml 2>/dev/null)
fi
[ -z "$DDEV_NAME" ] || [ "$DDEV_NAME" = "null" ] && DDEV_NAME="project"
# If docroot is set, use that value
if [ -f config/config.yml ]; then
  DOCROOT=$(yq '.drupal_webroot' config/config.yml 2>/dev/null)
fi
[ -z "$DOCROOT" ] || [ "$DOCROOT" = "null" ] && DOCROOT="web"
# If PHP version is set, use that value
if [ -f .ddev/config.yaml ]; then
  PHP_VERSION=$(yq '.php_version' .ddev/config.yaml 2>/dev/null)
fi
[ -z "$PHP_VERSION" ] || [ "$PHP_VERSION" = "null" ] && PHP_VERSION="8.3"
PROJECT_DIR=$(pwd)/project
PATH=$PATH:./vendor/bin
# Child scripts (sh ./scripts/...) only see exported variables
export DDEV_NAME DOCROOT PHP_VERSION PROJECT_DIR PATH
export SLACK_CHANNEL DDEV_PROVIDER DEPLOY_HOST
# Allow variables to be used in following steps
echo "DDEV_NAME=$DDEV_NAME" >> $BITBUCKET_PIPELINES_VARIABLES_PATH
echo "DDEV_PROVIDER=$DDEV_PROVIDER" >> $BITBUCKET_PIPELINES_VARIABLES_PATH
echo "DEPLOY_HOST=$DEPLOY_HOST" >> $BITBUCKET_PIPELINES_VARIABLES_PATH
echo "DOCROOT=$DOCROOT" >> $BITBUCKET_PIPELINES_VARIABLES_PATH
echo "PATH=$PATH" >> $BITBUCKET_PIPELINES_VARIABLES_PATH
echo "PHP_VERSION=$PHP_VERSION" >> $BITBUCKET_PIPELINES_VARIABLES_PATH
echo "PROJECT_DIR=$PROJECT_DIR" >> $BITBUCKET_PIPELINES_VARIABLES_PATH
echo "SLACK_CHANNEL=$SLACK_CHANNEL" >> $BITBUCKET_PIPELINES_VARIABLES_PATH
