FROM debian:trixie-slim

ADD --checksum=sha256:0c472702a866b95bae445cfda5cf9f927638dba5022e17f2667fcbb22a459b3b --chmod=755 \
    https://github.com/SnowballSH/Avalanche/releases/download/v5.0.0/Avalanche-5.0.0-x86_64-linux-v3 \
    /usr/local/bin/avalanche

ENTRYPOINT ["/usr/local/bin/avalanche"]
