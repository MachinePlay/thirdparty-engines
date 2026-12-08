FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends libnuma1 \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:42ecf34dfb60c628921b67704cc0364b4444f5dfccfac7ea1d644ec5da27d904 --chmod=755 \
    https://github.com/Yoshie2000/PlentyChess/releases/download/b-v8.0.0/PlentyChess-8.0.0-linux-bmi2 \
    /usr/local/bin/plentychess

ENTRYPOINT ["/usr/local/bin/plentychess"]
