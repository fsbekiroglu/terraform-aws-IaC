#!/bin/sh

set +x

# install nginx server
dnf install -y nginx

# start the server
systemctl start nginx

# boot enabled
systemctl enable nginx

set -x