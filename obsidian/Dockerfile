FROM debian:trixie-slim AS build

RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ make \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:5c71e1bbe4447bed471579553b5d98e98f09cfa007864ba8d8a6ff349f024311 \
    https://github.com/gab8192/Obsidian/archive/refs/tags/v16.0.tar.gz \
    /obsidian.tar.gz
ADD --checksum=sha256:26cc34cc2f8df06d2c0c0cc0c2fade6cd354326c5c73e363fa6284d3e3362b16 \
    https://github.com/gab8192/Obsidian-nets/releases/download/nets/net87perm.bin \
    /Obsidian-16.0/net87perm.bin
RUN tar xzf /obsidian.tar.gz && make -C /Obsidian-16.0 build=avx2

FROM debian:trixie-slim
COPY --from=build /Obsidian-16.0/Obsidian /usr/local/bin/obsidian
ENTRYPOINT ["/usr/local/bin/obsidian"]
