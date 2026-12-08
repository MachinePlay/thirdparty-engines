FROM debian:trixie-slim

ADD --checksum=sha256:6c48fb52934d49d3774633e32f0b4fb4796b1e2c63925f24167ef0f0c0d761c8 --chmod=755 \
    https://github.com/ChizhovVadim/CounterGo/releases/download/v1.55.0/counter-5.5-linux-amd64 \
    /usr/local/bin/counter

ENTRYPOINT ["/usr/local/bin/counter"]
