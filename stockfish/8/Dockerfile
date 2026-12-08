FROM debian:trixie-slim AS build

RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ make \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:e2b77d801d8837c22c2391b8cae08622c1434a2bb5947ddb08b081e1ad35c76c \
    https://github.com/official-stockfish/Stockfish/archive/refs/tags/sf_8.tar.gz \
    /stockfish.tar.gz
RUN tar xzf /stockfish.tar.gz \
    && make -C /Stockfish-sf_8/src build ARCH=x86-64-bmi2 COMP=gcc

FROM debian:trixie-slim
COPY --from=build /Stockfish-sf_8/src/stockfish /usr/local/bin/stockfish
ENTRYPOINT ["/usr/local/bin/stockfish"]
