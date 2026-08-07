FROM debian:bookworm-slim

WORKDIR /app

RUN apt-get update && apt-get install -y python3-flask

COPY app/ .

CMD ["flask", "run", "--host=0.0.0.0"]