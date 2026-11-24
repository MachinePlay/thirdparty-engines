FROM debian:trixie-slim

ADD --checksum=sha256:47770d8bc71755fca6ff92f0406454c0e3e37686b5ab63b39acfda97711f2cd6 --chmod=755 \
    https://github.com/DeveloperPaul123/byte-knight/releases/download/v4.0.0/byte-knight-v4.0.0-x86_64-unknown-linux-gnu \
    /usr/local/bin/byte-knight

ENTRYPOINT ["/usr/local/bin/byte-knight"]
