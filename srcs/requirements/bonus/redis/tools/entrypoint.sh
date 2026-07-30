#!/bin/sh

export REDIS_PASSWORD=$(cat /run/secrets/redis_password)
envsubst '${REDIS_PASSWORD}' < redis.conf.template > redis.conf

echo "Starting Redis Server..."
exec redis-server redis.conf