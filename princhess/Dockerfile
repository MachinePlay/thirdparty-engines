FROM debian:trixie-slim

ADD --checksum=sha256:81bb75382a7972b8a621006cde4d367ebe87307020e2eded12a8643edec5c374 --chmod=755 \
    https://github.com/princesslana/princhess/releases/download/0.22.0/princhess \
    /usr/local/bin/princhess

ENTRYPOINT ["/usr/local/bin/princhess"]
