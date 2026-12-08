FROM debian:trixie-slim AS fetch

RUN apt-get update \
    && apt-get install -y --no-install-recommends xz-utils \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:737fbaa8a1c52a526beb1336becc9a0e2f35c4fa16cd7fd5ce4e3f61eb7df02d \
    https://github.com/LeviGibson/eggnog-chess-engine/releases/download/5/eggnog-linux.tar.xz \
    /eggnog.tar.xz
RUN tar xJf /eggnog.tar.xz -C /opt

FROM debian:trixie-slim
COPY --from=fetch /opt/eggnog-linux/eggnog-chess-engine-avx2-linux /opt/eggnog/eggnog
COPY --from=fetch /opt/eggnog-linux/network.nnue /opt/eggnog-linux/network.nnom /opt/eggnog/
# Loads its networks from the working directory.
WORKDIR /opt/eggnog
ENTRYPOINT ["/opt/eggnog/eggnog"]
