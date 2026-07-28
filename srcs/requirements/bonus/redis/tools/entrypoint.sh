#!/bin/sh

export REDIS_PASSWORD=$(cat /run/secrets/redis_password)
envsubst '${REDIS_PASSWORD}' < /etc/redis/redis.conf.template > /etc/redis/redis.conf

echo "Starting Redis Server..."
exec redis-server /etc/redis/redis.conf