#!/bin/bash
set -e

source "$(dirname "$0")/.env"

echo "=== Actualitzant sistema ==="
sudo apt update && sudo apt upgrade -y

echo "=== Instal·lant Apache, MariaDB i utilitats ==="
sudo apt install -y apache2 mariadb-server unzip curl git cron

echo "=== Instal·lant PHP 8.3 i extensions per a Moodle ==="
sudo apt install -y \
    php8.3 php8.3-cli libapache2-mod-php8.3 \
    php8.3-mysql php8.3-xml php8.3-mbstring php8.3-curl \
    php8.3-zip php8.3-gd php8.3-intl php8.3-soap \
    php8.3-ldap php8.3-exif php8.3-bcmath php8.3-opcache

echo "=== Configurant php.ini (max_input_vars = 5000) ==="
for ini in /etc/php/8.3/apache2/php.ini /etc/php/8.3/cli/php.ini; do
    sudo sed -i 's/^;*max_input_vars.*/max_input_vars = 5000/' "$ini"
    sudo sed -i 's/^;*memory_limit.*/memory_limit = 256M/' "$ini"
    sudo sed -i 's/^;*upload_max_filesize.*/upload_max_filesize = 100M/' "$ini"
    sudo sed -i 's/^;*post_max_size.*/post_max_size = 100M/' "$ini"
done

echo "=== Activant mòduls d'Apache i reiniciant serveis ==="
sudo a2enmod rewrite ssl headers
sudo systemctl enable --now apache2 mariadb cron
sudo systemctl restart apache2

echo "=== Pila LAMP instal·lada correctament ==="