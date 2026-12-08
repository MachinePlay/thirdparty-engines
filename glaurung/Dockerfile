FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends glaurung=2.2-6 \
    && rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["/usr/games/glaurung"]
