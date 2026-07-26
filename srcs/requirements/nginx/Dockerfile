FROM debian:stable

RUN apt-get update && apt-get install -y nginx gettext-base openssl

COPY conf/default.template /etc/nginx/sites-available/default.template

COPY tools/entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh