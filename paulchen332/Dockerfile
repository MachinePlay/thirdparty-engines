FROM debian:trixie-slim AS fetch

RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:399bd464927f84a399605b0d9ccfde8870d014e82615bdc2ac18c884ada205fd \
    https://github.com/hannahlenk/paulchen332/releases/download/v0.1.1/paulchen332v0.1.1_linux.zip \
    /a.zip
RUN unzip -j /a.zip 'paulchen332_avx2_bmi2' -d /out

FROM debian:trixie-slim
COPY --from=fetch --chmod=755 /out/paulchen332_avx2_bmi2 /usr/local/bin/paulchen332
ENTRYPOINT ["/usr/local/bin/paulchen332"]
