FROM debian:trixie-slim AS build

RUN apt-get update \
    && apt-get install -y --no-install-recommends gcc libc6-dev make \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:ddcd263e493987bd7408a5267bc708f667142e5a3f47b0912cd122f2be643a98 \
    https://github.com/TerjeKir/weiss/archive/refs/tags/v2.0.tar.gz \
    /weiss.tar.gz
# Upstream's flags add -march=native and -Werror, which newer gcc trips.
RUN tar xzf /weiss.tar.gz \
    && make -C /weiss-2.0/src pgo CFLAGS="-std=gnu11 -O3 -flto -march=x86-64-v3 -DUSE_PEXT"

FROM debian:trixie-slim
COPY --from=build /weiss-2.0/src/weiss /usr/local/bin/weiss
ENTRYPOINT ["/usr/local/bin/weiss"]
