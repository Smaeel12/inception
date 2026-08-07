FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y nginx gettext-base openssl

COPY conf/default.template /etc/nginx/sites-available/

COPY tools/entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]