#!/bin/sh

PACKAGE="mediacurrent/ci-scripts"

PACKAGE_DIR="./vendor/${PACKAGE}"
PACKAGE_REPO="https://bitbucket.org/${PACKAGE}.git"

if [ -z "$(ls -A ${PACKAGE_DIR} 2>/dev/null)" ]; then

  mkdir -p $PACKAGE_DIR

  VERSION="main"

  if [ -f composer.lock ]; then
    VERSION=$(jq -r --arg name "$PACKAGE" '."packages-dev"[] | select(.name == $name) | .version' composer.lock)
  fi
  # Composer dev-* versions map to Git branch names without the leading "dev-" (see composer.lock source URL)
  GIT_REF="$VERSION"
  case "$VERSION" in
    dev-*) GIT_REF="${VERSION#dev-}" ;;
  esac
  git clone -b "$GIT_REF" "$PACKAGE_REPO" "$PACKAGE_DIR"
fi