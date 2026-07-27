FROM debian:stable

RUN apt-get update && apt-get install -y redis gettext-base

COPY conf/redis.conf.template /etc/redis/

COPY tools/entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh