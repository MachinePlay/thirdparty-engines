FROM debian:trixie-slim

ADD --checksum=sha256:3cbf5a86b8af4b5e25ccc5a227c5b4557974b8679349c005627c9be16dc9b912 --chmod=755 \
    https://github.com/GediminasMasaitis/4k-dot-c/releases/download/v10.0/4kc \
    /usr/local/bin/4kc

ENTRYPOINT ["/usr/local/bin/4kc"]
