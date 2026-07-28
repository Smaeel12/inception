FROM debian:stable

RUN apt-get update && apt-get install -y python3-flask

COPY app/ /app

WORKDIR /app