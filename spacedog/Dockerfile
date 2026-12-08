FROM debian:trixie-slim

ADD --checksum=sha256:f879ca802a528142b9bd0e0e985708bc44af154b78663047745261b12b0c2157 --chmod=755 \
    https://github.com/thorsilver/SpaceDog/releases/download/v0.97.7/SpaceDog-Linux \
    /usr/local/bin/spacedog

# Its console prompt prefixes the first UCI reply ("SpaceDog > id name …").
ENTRYPOINT ["sh", "-c", "/usr/local/bin/spacedog | sed -u 's/^SpaceDog > //'"]
