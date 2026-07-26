#!/bin/sh

cd /srv/www/wordpress

MYSQL_USER_PASSWORD=$(cat /run/secrets/db_user_password)
echo "Waiting for database connection..."
while ! php -r "mysqli_connect('${MYSQL_HOSTNAME}', '${MYSQL_USERNAME}', '${MYSQL_USER_PASSWORD}');" 2>/dev/null; do
    sleep 1
done

if [ ! -f /srv/www/wordpress/wp-config.php ]; then
    echo "Downloading wordpress..."
    wp --allow-root core download

    echo "Configuring wordpress..."
    wp --allow-root config create \
        --dbname=${MYSQL_DATABASE} \
        --dbuser=${MYSQL_USERNAME} \
        --dbpass=${MYSQL_USER_PASSWORD} \
        --dbhost=${MYSQL_HOSTNAME}
fi

if ! wp --allow-root core is-installed 2>/dev/null; then
    WP_ADMIN_PASSWORD=$(cat /run/secrets/wp_admin_password)
    echo "Installing wordpress..."
    wp --allow-root core install \
        --title="MyInception" \
        --url="https://${DOMAIN_NAME}" \
        --admin_user=${WP_ADMIN_USERNAME} \
        --admin_password=${WP_ADMIN_PASSWORD} \
        --admin_email=${WP_ADMIN_EMAIL} \
        --skip-email

    WP_USER_PASSWORD=$(cat /run/secrets/wp_user_password)
    echo "creating second user..."
    wp --allow-root user create \
        ${WP_USER_USERNAME} \
        ${WP_USER_EMAIL} \
        --role="editor" \
        --user_pass=${WP_USER_PASSWORD}
fi

echo "Starting php-fpm..."
exec php-fpm8.4 -F