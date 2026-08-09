#!/bin/sh

cd /srv/www/wordpress

MYSQL_USER_PASSWORD=$(cat /run/secrets/db_user_password)
echo "Waiting for database connection..."
while ! php -r "mysqli_connect('${WP_DATABASE_HOST}', '${WP_DATABASE_USER}', '${MYSQL_USER_PASSWORD}');" 2>/dev/null; do
    sleep 1
done

if [ ! -f /srv/www/wordpress/wp-config.php ]; then
    echo "Downloading wordpress..."
    wp --allow-root core download

    echo "Configuring wordpress..."
    wp --allow-root config create \
        --dbname=${WP_DATABASE_NAME} \
        --dbuser=${WP_DATABASE_USER} \
        --dbpass=${MYSQL_USER_PASSWORD} \
        --dbhost=${WP_DATABASE_HOST}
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

    REDIS_PASSWORD=$(cat /run/secrets/redis_password)
    echo "Configuring redis..." 
    wp --allow-root config set WP_REDIS_HOST ${REDIS_HOST}
    wp --allow-root config set WP_REDIS_PORT ${REDIS_PORT} --raw
    wp --allow-root --quiet config set WP_REDIS_PASSWORD ${REDIS_PASSWORD}
    wp --allow-root plugin install redis-cache --activate
    wp --allow-root redis enable

    wp --allow-root option update permalink_structure "/%postname%/"
    wp --allow-root rewrite flush
    wp --allow-root theme activate twentytwentyfour

    chown -R www-data:www-data /srv/www/wordpress
fi



echo "Starting php-fpm..."
exec php-fpm8.2 -F