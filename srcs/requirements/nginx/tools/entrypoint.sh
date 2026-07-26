#!/bin/bash

if [ ! -d /etc/nginx/ssl ]; then
    mkdir -p /etc/nginx/ssl

    echo "Generating ssl certificates..."
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout /etc/nginx/ssl/${DOMAIN_NAME}.key \
        -out /etc/nginx/ssl/${DOMAIN_NAME}.crt \
        -subj "/C=MA/ST=Marrakesh-Safi/L=BenGuerir/O=42/OU=42/CN=${DOMAIN_NAME}" 2>/dev/null
fi

envsubst '${DOMAIN_NAME} ${WORDPRESS_DIR}' < /etc/nginx/sites-available/default.template > /etc/nginx/sites-available/default

echo "Starting Nginx..."
exec nginx -g "daemon off;"