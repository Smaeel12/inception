FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y adminer

RUN a2enconf adminer.conf

ENTRYPOINT [ "apache2ctl", "-D", "FOREGROUND", "-c", "ServerName adminer" ] 