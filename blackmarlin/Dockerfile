FROM debian:trixie-slim

ADD --checksum=sha256:980bd51860fc1cc61fd2216d5ca25fbcef1b5488bde1bce379d022b38b750642 --chmod=755 \
    https://github.com/jnlt3/blackmarlin/releases/download/9.0/blackmarlin-linux-x86-64-v3 \
    /usr/local/bin/blackmarlin

ENTRYPOINT ["/usr/local/bin/blackmarlin"]
