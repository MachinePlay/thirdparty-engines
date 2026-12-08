FROM debian:trixie-slim

ADD --checksum=sha256:768224f9610cbaf1b0bf7155e6b709a7c9f1f5b6dd30ff56ab40e1006570739d --chmod=755 \
    https://github.com/MinusKelvin/ice4/releases/download/v6.1/ice4-ob \
    /usr/local/bin/ice4

ENTRYPOINT ["/usr/local/bin/ice4"]
