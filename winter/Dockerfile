FROM debian:trixie-slim AS fetch

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:a1d5bb01bd8a72a571ffd30b8e0c8d108d104ab0667b823626cf488d691b963b \
    https://github.com/rosenthj/Winter/releases/download/v5.0/Winter_v5.0_JA_Linux.zip \
    /a.zip
RUN unzip -j /a.zip 'linux/winter_50_64_ja_bmi2_linux' -d /out

FROM debian:trixie-slim
COPY --from=fetch --chmod=755 /out/winter_50_64_ja_bmi2_linux /usr/local/bin/winter
ENTRYPOINT ["/usr/local/bin/winter"]
