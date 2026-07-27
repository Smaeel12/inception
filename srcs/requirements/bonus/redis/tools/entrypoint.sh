#!/bin/sh

export REDIS_USER_PASSWORD=$(cat /run/secrets/redis_user_password)
envsubst '${REDIS_USER_PASSWORD}' < /etc/redis/redis.conf.template > /etc/redis/redis.conf

echo "Starting Redis Server..."
exec redis-server /etc/redis/redis.conf