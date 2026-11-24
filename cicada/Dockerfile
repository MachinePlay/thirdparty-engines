FROM debian:trixie-slim AS fetch

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:c68b061833f5eeb4536f353d1cf6a6af1f22587f0cc96ac0d072ab19557d7ae8 \
    https://github.com/mkyl/cicada/releases/download/v0.1/cicada-linux-v0.1.zip \
    /cicada.zip
RUN unzip /cicada.zip cicada -d /

FROM debian:trixie-slim
COPY --from=fetch /cicada /usr/local/bin/cicada
# Ignores `go movetime`; plays fine on the clock, which is all fastchess sends.
ENTRYPOINT ["/usr/local/bin/cicada"]
