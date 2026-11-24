FROM debian:trixie-slim

ADD --checksum=sha256:a05d49eed69bf340beda9706a25a1241eb157c12043c31054b9be8e5035e3cb8 --chmod=755 \
    https://github.com/jszczerbinsky/zeppelin/releases/download/v1.5.0/zeppelin-v1.5.0-linux-x86_64-avx2 \
    /usr/local/bin/zeppelin

ENTRYPOINT ["/usr/local/bin/zeppelin"]
