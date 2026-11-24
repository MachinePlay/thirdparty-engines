FROM debian:trixie-slim

# CCI rates it under PyPy, which is several times faster than CPython here.
RUN apt-get update \
    && apt-get install -y --no-install-recommends pypy3 \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:5fc19000536ed341aa0119905fecd2e71fae6b053236122a0810f1ae9e58e093 \
    https://github.com/fizban99/micropython-usunfish/archive/refs/tags/v1.4.tar.gz \
    /tmp/usunfish.tar.gz
RUN tar xzf /tmp/usunfish.tar.gz -C /opt && rm /tmp/usunfish.tar.gz

WORKDIR /opt/micropython-usunfish-1.4
ENTRYPOINT ["pypy3", "uci.py"]
