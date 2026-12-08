FROM debian:trixie-slim AS fetch

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:06b02865f7b600a4f9ca1eea80d9fe7a9af5b0d1208dbb72cfb3f5be4db0a9d2 \
    https://github.com/nhamil/halcyon/releases/download/hc_1/halcyon-1-linux-x64.zip \
    /a.zip
RUN unzip -j /a.zip 'halcyon-1-linux-x64/halcyon-1-linux-x64-bmi2' -d /out

FROM debian:trixie-slim
COPY --from=fetch --chmod=755 /out/halcyon-1-linux-x64-bmi2 /usr/local/bin/halcyon
ENTRYPOINT ["/usr/local/bin/halcyon"]
