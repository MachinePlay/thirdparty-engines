FROM debian:trixie-slim

ADD --checksum=sha256:01aa7cfa6135a5ddd24ad80a85945b0b1c310d7f1f3fb41e3bea4951f38ef8f7 --chmod=755 \
    https://github.com/Ciekce/Stormphrax/releases/download/v8.0.0/stormphrax-8.0.0-avx2-bmi2 \
    /usr/local/bin/stormphrax

ENTRYPOINT ["/usr/local/bin/stormphrax"]
