FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends toga2=3.0.0.1SE1-4 \
    && rm -rf /var/lib/apt/lists/*

ENTRYPOINT ["/usr/games/toga2"]
