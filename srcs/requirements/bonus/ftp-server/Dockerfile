FROM debian:stable

RUN apt-get update && apt-get install -y vsftpd

COPY conf/vsftpd.conf /etc/

RUN useradd --create-home --shell /bin/sh ftpsecure

ENTRYPOINT ["vsftpd"]