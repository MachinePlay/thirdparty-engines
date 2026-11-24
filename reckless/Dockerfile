FROM debian:trixie-slim

ADD --checksum=sha256:09ba1634faaffec55d237a7efecfb27d5152f6f1400f24dd63af9bde00a054f6 --chmod=755 \
    https://github.com/codedeliveryservice/Reckless/releases/download/v0.9.0/reckless-linux-avx2 \
    /usr/local/bin/reckless

ENTRYPOINT ["/usr/local/bin/reckless"]
