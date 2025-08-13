#!/bin/bash

USER_NAME=$(whoami)

SRC_DIR="/home/$USER_NAME/Desenvolvimento/startpage/"
DEST_DIR="/var/www/startpage/"

sudo rsync -av --delete "$SRC_DIR" "$DEST_DIR"
sudo chown -R www-data:www-data "$DEST_DIR"
