#!/bin/bash
set -e

source "$(dirname "$0")/.env"

echo "=== Instal·lant Certbot ==="
sudo apt update
sudo apt install -y certbot python3-certbot-apache

echo "=== Sol·licitant certificat HTTPS per a $DOMAIN ==="
sudo certbot --apache \
    -d "$DOMAIN" \
    --non-interactive \
    --agree-tos \
    -m "$CERTBOT_EMAIL" \
    --redirect

echo "=== HTTPS configurat correctament ==="