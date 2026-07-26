#!/bin/sh

if [ ! -d /var/lib/mysql/${MYSQL_DATABASE} ]; then
    echo "Creating the wordpress database..."
    service mariadb start
    sleep 3

    MYSQL_USER_PASSWORD=$(cat /run/secrets/db_user_password)
    mariadb -h localhost -e "CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE}"
    mariadb -h localhost -e "CREATE USER IF NOT EXISTS ${MYSQL_USERNAME}@'%' IDENTIFIED BY '${MYSQL_USER_PASSWORD}'"
    mariadb -h localhost -e "GRANT ALL PRIVILEGES ON  ${MYSQL_DATABASE}.* TO ${MYSQL_USERNAME}@'%'"

    MYSQL_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)
    mariadb -h localhost -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}'"

    echo "Stopping MariaDB database server: mariadbd..."
    mysqladmin -uroot -p"${MYSQL_ROOT_PASSWORD}" shutdown
    sleep 2
fi

echo "Starting MariaDB..."
exec mariadbd-safe