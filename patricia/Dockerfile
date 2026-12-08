FROM debian:trixie-slim

ADD --checksum=sha256:29b946070d5482090b68d63b95f5bcd149e9febc58b988bea3f2282d304cfa18 --chmod=755 \
    https://github.com/Adam-Kulju/Patricia/releases/download/5.1/patricia_v3 \
    /usr/local/bin/patricia

ENTRYPOINT ["/usr/local/bin/patricia"]
