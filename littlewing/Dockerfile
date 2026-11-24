FROM debian:trixie-slim AS fetch

ADD --checksum=sha256:5d03134be55253e1db8e3ba4b28e7d31f376276e15e3d1b6629684137e91873f \
    https://github.com/vinc/littlewing/releases/download/v0.8.1/littlewing-linux-amd64-v2.gz \
    /littlewing.gz
RUN gunzip /littlewing.gz && chmod 755 /littlewing

FROM debian:trixie-slim
COPY --from=fetch /littlewing /usr/local/bin/littlewing
ENTRYPOINT ["/usr/local/bin/littlewing"]
