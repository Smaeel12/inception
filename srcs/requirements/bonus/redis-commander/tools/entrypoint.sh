#!/bin/sh

export REDIS_PASSWORD=$(cat /run/secrets/redis_password)
envsubst '${REDIS_PASSWORD}' < default.template.json > default.json

echo "Starting redis-commander..."
exec redis-commander