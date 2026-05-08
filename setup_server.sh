#!/usr/bin/env bash
set -euo pipefail

SITE_ROOT="/usr/share/nginx/html"
NGINX_CONF_SOURCE="/tmp/mywebsite.conf"
NGINX_CONF_TARGET="/etc/nginx/conf.d/mywebsite.conf"
APP_SOURCE_DIR="/tmp/php-website"

echo "Installing nginx and PHP-FPM..."
sudo dnf -y install nginx php php-fpm

echo "Enabling services..."
sudo systemctl enable nginx
sudo systemctl enable php-fpm

echo "Starting services..."
sudo systemctl start nginx
sudo systemctl start php-fpm

echo "Backing up nginx.conf if backup is missing..."
if [ ! -f /etc/nginx/nginx.conf.bak ]; then
    sudo cp /etc/nginx/nginx.conf /etc/nginx/nginx.conf.bak
fi

echo "Deploying application files..."
sudo mkdir -p "$SITE_ROOT"
sudo rm -rf "$SITE_ROOT"/*
sudo cp -r "$APP_SOURCE_DIR"/* "$SITE_ROOT"/

echo "Installing nginx site config..."
sudo mv "$NGINX_CONF_SOURCE" "$NGINX_CONF_TARGET"

echo "Validating nginx configuration..."
sudo nginx -t

echo "Reloading services..."
sudo systemctl restart php-fpm
sudo systemctl restart nginx

echo "Deployment complete. Open: http://18.156.121.99/"
