#!/bin/bash

service mariadb start

while ! mariadb-admin ping --silent; do
    sleep 1
done

if [ -d "/var/lib/mysql/$MYSQL_DATABASE" ]; then 
    echo "Database $MYSQL_DATABASE already exists. Skipping setup..."
else
    echo "Setting up database..."
    
    mysql -e "CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;"

    mysql -e "CREATE USER IF NOT EXISTS \`${MYSQL_USER}\`@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';"
    mysql -e "GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO \`${MYSQL_USER}\`@'%';"
    
    mysql -e "FLUSH PRIVILEGES;"
    
    mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';"
fi

mysqladmin -u root -p$MYSQL_ROOT_PASSWORD shutdown

exec mysqld_safe
