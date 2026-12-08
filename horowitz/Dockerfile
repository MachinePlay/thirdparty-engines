FROM debian:trixie-slim AS build

RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ make \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:1f9a89a980160ba8e3e35e7e4d0ac464675432e5d857672b66e26f5b248586a7 \
    https://github.com/lukazsdev/horowitz/archive/refs/tags/v2.2.0.tar.gz \
    /horowitz.tar.gz
RUN tar xzf /horowitz.tar.gz \
    && make -C /horowitz-2.2.0/src TARGET=-march=x86-64-v3

FROM debian:trixie-slim
COPY --from=build /horowitz-2.2.0/src/horowitz /usr/local/bin/horowitz
ENTRYPOINT ["/usr/local/bin/horowitz"]
