FROM debian:trixie-slim

ADD --checksum=sha256:6554e1b63a5f7d3faff9ecd2a6a7807d05358119d2a29a37f4ede44c4a2f4173 --chmod=755 \
    https://github.com/liamt19/Horsie/releases/download/v1.1/horsie-1_1-v3 \
    /usr/local/bin/horsie

ENTRYPOINT ["/usr/local/bin/horsie"]
