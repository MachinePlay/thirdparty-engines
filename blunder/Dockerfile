FROM debian:trixie-slim AS fetch

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:138931552c49693b9460c6a9914c67aa980d72998e571ea26c4a3812b81a294d \
    https://github.com/deanmchris/blunder/releases/download/v8.5.5/blunder-8.5.5.zip \
    /a.zip
RUN unzip -j /a.zip 'blunder-8.5.5/linux/blunder-8.5.5-avx2' -d /out

FROM debian:trixie-slim
COPY --from=fetch --chmod=755 /out/blunder-8.5.5-avx2 /usr/local/bin/blunder
ENTRYPOINT ["/usr/local/bin/blunder"]
