FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y vsftpd

COPY conf/vsftpd.conf /etc/

RUN useradd --create-home --shell /usr/sbin/nologin ftpsecure
RUN usermod --home /srv/ftp --shell /usr/sbin/nologin www-data

RUN mkdir -p /var/run/vsftpd/empty

ENTRYPOINT ["vsftpd"]