FROM debian:trixie-slim

ADD --checksum=sha256:c2bcebbebcd6c34a479f687b2cb161c5424aa9de852e1a0de0524d14c3194828 --chmod=755 \
    https://github.com/maelic13/whitespine/releases/download/v1.4.0/whitespine-v1.4.0-linux-x64 \
    /usr/local/bin/whitespine

ENTRYPOINT ["/usr/local/bin/whitespine"]
