#!/usr/bin/env bash
# Deploys the website to Nginx on an Ubuntu server.
# Usage: ./deploy.sh
set -euo pipefail

# Install Nginx if it is missing
if ! command -v nginx >/dev/null 2>&1; then
  sudo apt update
  sudo apt install -y nginx
fi

# Copy site files into Nginx's web root
sudo cp index.html /var/www/html/index.html

# Make sure Nginx is enabled and running, then validate and reload its config
sudo systemctl enable --now nginx
sudo nginx -t
sudo systemctl reload nginx

echo "Deployed. Open: http://$(curl -s http://checkip.amazonaws.com)"
