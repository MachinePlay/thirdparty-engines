FROM debian:trixie-slim

ADD --checksum=sha256:07e680ffc3a0e7c8f184dfb221e3c7da1a577f6cd3b08e5474be3c4896925e53 --chmod=755 \
    https://github.com/KierenP/Halogen/releases/download/v16/Halogen-16.0.0-linux-x86_64-avx2-pext \
    /usr/local/bin/halogen

ENTRYPOINT ["/usr/local/bin/halogen"]
