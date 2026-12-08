FROM debian:trixie-slim

ADD --checksum=sha256:086e26522a380e153916877bee1634c2ea3e4ad87e6883c73b315ef7eb47ef28 --chmod=755 \
    https://github.com/cimarronOST/Monolith/releases/download/v3/Monolith-linux-x86-64-pext \
    /usr/local/bin/monolith

ENTRYPOINT ["/usr/local/bin/monolith"]
