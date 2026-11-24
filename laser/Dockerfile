FROM debian:trixie-slim AS build

RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ make \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:bdd6954a4aa902445a8caa3b809ec986aff869514a8e7465fd0d2fe4834f2347 \
    https://github.com/jeffreyan11/laser-chess-engine/archive/refs/tags/v1.7.tar.gz \
    /laser.tar.gz
RUN tar xzf /laser.tar.gz && make -C /laser-chess-engine-1.7/src BMI2=true

FROM debian:trixie-slim
COPY --from=build /laser-chess-engine-1.7/src/laser /usr/local/bin/laser
ENTRYPOINT ["/usr/local/bin/laser"]
