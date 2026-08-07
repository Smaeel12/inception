FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y redis gettext-base

COPY tools/entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /etc/redis/

COPY conf/redis.conf.template .

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]