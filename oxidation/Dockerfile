FROM debian:trixie-slim

ADD --checksum=sha256:7b29daa756bbff2c4f4b4cc3fc528f3cc204fc933b480884d82fd13b49b4b177 --chmod=755 \
    https://github.com/Mathmagician8191/Liberty-Chess/releases/download/v0.7.2/oxidation-0.7.2 \
    /usr/local/bin/oxidation

ENTRYPOINT ["/usr/local/bin/oxidation"]
