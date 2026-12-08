FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends gnuchess=6.2.9-0.1 \
    && rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["/usr/games/gnuchess", "--uci"]
