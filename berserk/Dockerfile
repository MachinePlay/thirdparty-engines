FROM debian:trixie-slim AS build

RUN apt-get update \
    && apt-get install -y --no-install-recommends clang libclang-rt-dev make llvm \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:3031835f691cf6f42e31c4f385563ac44649ca1dc44e0b86459de8ebef9e1b2d \
    https://github.com/jhonnold/berserk/archive/refs/tags/14.tar.gz \
    /berserk.tar.gz
ADD --checksum=sha256:9b84c340af7e45f6e07f0046235ccb327f4ae0840c8ee2c4b97b99121e5c5084 \
    https://github.com/jhonnold/berserk/releases/download/14/berserk-9b84c340af7e.nn \
    /berserk-14/src/berserk-9b84c340af7e.nn
RUN tar xzf /berserk.tar.gz && make -C /berserk-14/src pgo ARCH=avx2-pext

FROM debian:trixie-slim
COPY --from=build /berserk-14/src/berserk /usr/local/bin/berserk
ENTRYPOINT ["/usr/local/bin/berserk"]
