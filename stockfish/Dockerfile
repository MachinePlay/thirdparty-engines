FROM debian:trixie-slim AS fetch

ADD --checksum=sha256:9defc0d4e55d49c65a6d042f3e571a39fcea499ade6dbe741b53b8c65e03611f \
    https://github.com/official-stockfish/Stockfish/releases/download/sf_19/stockfish-linux-x86-64-universal.tar.gz \
    /stockfish.tar.gz
RUN tar xzf /stockfish.tar.gz stockfish/stockfish-linux-x86-64-universal

FROM debian:trixie-slim
COPY --from=fetch /stockfish/stockfish-linux-x86-64-universal /usr/local/bin/stockfish
ENTRYPOINT ["/usr/local/bin/stockfish"]
