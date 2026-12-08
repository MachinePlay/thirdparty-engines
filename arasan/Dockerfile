FROM debian:trixie-slim AS fetch

ADD --checksum=sha256:33c0c4f8f70c3ed5e4aa086b9cffd542ad7af616ab4adc9662e9b56fcff91ac5 \
    https://github.com/jdart1/arasan-chess/releases/download/v26.1/arasan-linux-binaries-26.1.tar.gz \
    /arasan.tar.gz
RUN tar xzf /arasan.tar.gz

FROM debian:trixie-slim
COPY --from=fetch /26.1/arasanx-64-avx2-bmi2 /opt/arasan/arasan
COPY --from=fetch /26.1/arasanv8-20261005.nnue /opt/arasan/
ENTRYPOINT ["/opt/arasan/arasan"]
