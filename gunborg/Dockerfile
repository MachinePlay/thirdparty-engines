FROM debian:trixie-slim AS fetch

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:13b9878acb5c5edc6a4025aa46f176340481785650f4de0021947927f734dd4b \
    https://github.com/torgnil/gunborg/releases/download/v1.35/gunborg-1.35.zip \
    /a.zip
RUN unzip -j /a.zip 'gunborg-1.35/gunborg1.35_linux64m' -d /out

FROM debian:trixie-slim
COPY --from=fetch --chmod=755 /out/gunborg1.35_linux64m /usr/local/bin/gunborg
ENTRYPOINT ["/usr/local/bin/gunborg"]
