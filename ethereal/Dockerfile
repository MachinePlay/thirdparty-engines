FROM debian:trixie-slim AS build

RUN apt-get update \
    && apt-get install -y --no-install-recommends gcc libc6-dev \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:afb5860be057bfab705f95cfdb47d7902f4afb4dee95975f14daaded924a0fda \
    https://github.com/AndyGrant/Ethereal/archive/refs/tags/v13.00.tar.gz \
    /ethereal.tar.gz
RUN tar xzf /ethereal.tar.gz && cd /Ethereal-13.00/src \
    && gcc -O3 -std=gnu11 -DNDEBUG -DUSE_NNUE=0 -DUSE_POPCNT -DUSE_PEXT -flto \
        -march=x86-64-v3 *.c pyrrhic/tbprobe.c -lpthread -lm -o Ethereal

FROM debian:trixie-slim
COPY --from=build /Ethereal-13.00/src/Ethereal /usr/local/bin/ethereal
ENTRYPOINT ["/usr/local/bin/ethereal"]
