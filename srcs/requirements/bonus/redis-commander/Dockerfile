FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y nodejs npm gettext-base

RUN npm install -g redis-commander

WORKDIR /usr/local/lib/node_modules/redis-commander/config

COPY conf/default.template.json .

COPY tools/entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]