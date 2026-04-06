#!/bin/sh

echo "Set php version"
cd $PROJECT_DIR
update-alternatives --set php /usr/bin/php${PHP_VERSION}