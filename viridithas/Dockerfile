FROM debian:trixie-slim

ADD --checksum=sha256:eb53de2fde546f3ba294407e3e8986dc3859bb1818f2ef4cf2fd85d077779973 --chmod=755 \
    https://github.com/cosmobobak/viridithas/releases/download/v20.0.0/viridithas-20-linux-x86-64-v3 \
    /usr/local/bin/viridithas

ENTRYPOINT ["/usr/local/bin/viridithas"]
