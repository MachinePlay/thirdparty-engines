FROM debian:trixie-slim

ADD --checksum=sha256:f54aad6ded6b6c829f1398d0944b8ee25218e22986ec761790332395422c5d4c --chmod=755 \
    https://github.com/bsamseth/goldfish/releases/download/v2.1.1/goldfish-x86_64-linux-gnu \
    /usr/local/bin/goldfish

ENTRYPOINT ["/usr/local/bin/goldfish"]
