#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/.env"

echo "=== 1. Creant base de dades i usuari ==="
sudo mysql -e "CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
sudo mysql -e "CREATE USER IF NOT EXISTS '${DB_USER}'@'${DB_HOST}' IDENTIFIED BY '${DB_PASS}';"
sudo mysql -e "GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'${DB_HOST}';"
sudo mysql -e "FLUSH PRIVILEGES;"

echo "=== 2. Descarregant Moodle 5.3 ==="
cd /tmp
curl -fsSL -o moodle-latest-503.tgz https://download.moodle.org/download.php/direct/stable503/moodle-latest-503.tgz
sudo rm -rf "$MOODLE_DIR"
sudo tar -xzf moodle-latest-503.tgz -C /var/www/
rm -f moodle-latest-503.tgz

echo "=== 3. Creant moodledata fora de public/ i assignant permisos ==="
sudo mkdir -p "$MOODLE_DATA"
sudo chown -R www-data:www-data "$MOODLE_DIR" "$MOODLE_DATA"
sudo find "$MOODLE_DIR" -type d -exec chmod 755 {} \;
sudo find "$MOODLE_DIR" -type f -exec chmod 644 {} \;
sudo chmod -R 770 "$MOODLE_DATA"

echo "=== 4. Configurant host virtual d'Apache ==="
sudo sed "s/\${DOMAIN}/$DOMAIN/g" "$SCRIPT_DIR/../conf/moodle.conf" | sudo tee /etc/apache2/sites-available/moodle.conf > /dev/null
sudo a2dissite 000-default.conf || true
sudo a2ensite moodle.conf
sudo systemctl reload apache2

echo "=== 5. Instal·lant Moodle via CLI ==="
sudo -u www-data php "$MOODLE_DIR/admin/cli/install.php" \
    --lang="$MOODLE_LANG" \
    --wwwroot="$MOODLE_URL" \
    --dataroot="$MOODLE_DATA" \
    --dbtype=mariadb \
    --dbhost="$DB_HOST" \
    --dbname="$DB_NAME" \
    --dbuser="$DB_USER" \
    --dbpass="$DB_PASS" \
    --fullname="$MOODLE_FULLNAME" \
    --shortname="$MOODLE_SHORTNAME" \
    --adminuser="$MOODLE_ADMIN_USER" \
    --adminpass="$MOODLE_ADMIN_PASS" \
    --adminemail="$MOODLE_ADMIN_EMAIL" \
    --non-interactive \
    --agree-license

echo "=== 6. Configurant cron cada minut ==="
(sudo crontab -u www-data -l 2>/dev/null | grep -v "admin/cli/cron.php"; echo "* * * * * /usr/bin/php ${MOODLE_DIR}/admin/cli/cron.php >/dev/null") | sudo crontab -u www-data -

echo "=== Moodle desplegat correctament a $MOODLE_URL ==="v