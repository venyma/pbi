#!/bin/bash

DB_NAME="phpbb_db"
DB_USER="phpbb_user"
DB_PASS="YourStrongPassword123!"
PHPBB_VER="3.3.11"

echo "Updating"
apt update && apt upgrade -y
apt install -y apache2 mariadb-server php libapache2-mod-php \
php-gd php-curl php-xml php-mbstring php-mysql php-zip unzip wget

echo "Configuring the database"
mysql -e "CREATE DATABASE $DB_NAME;"
mysql -e "CREATE USER '$DB_USER'@'localhost' IDENTIFIED BY '$DB_PASS';"
mysql -e "GRANT ALL PRIVILEGES ON $DB_NAME.* TO '$DB_USER'@'localhost';"
mysql -e "FLUSH PRIVILEGES;"

echo "Downloading phpBB $PHPBB_VER"
cd /tmp
wget "https://download.phpbb.com"
unzip "phpBB-$PHPBB_VER.zip"
mv phpBB3 /var/www/html/phpbb

echo "Setting permissions"
chown -R www-data:www-data /var/www/html/phpbb
chmod -R 755 /var/www/html/phpbb

# uncomment if you use apache
# echo "Restarting Apache"
# systemctl restart apache2

echo "oi mate"
echo "done"
echo "Finish the install at http://$(hostname -I | awk '{print $1}')/phpbb/install"
echo "Database: $DB_NAME | User: $DB_USER | Pass: $DB_PASS"
echo "Copyright (C) Skarg"
