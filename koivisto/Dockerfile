FROM debian:trixie-slim

ADD --checksum=sha256:1c28f937c0dae37e7f3834f8d0ce318d77da33bf2d392b23597c4b4b67e99b36 --chmod=755 \
    https://github.com/Luecx/Koivisto/releases/download/v9.0/Koivisto_9.0-linux-avx2-pgo \
    /usr/local/bin/koivisto

ENTRYPOINT ["/usr/local/bin/koivisto"]
