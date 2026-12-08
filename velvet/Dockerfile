FROM debian:trixie-slim

ADD --checksum=sha256:33ead45675bb7fbe856c70c05a3a492e74ac01c54d359ae0d2e47b173452e3b4 --chmod=755 \
    https://github.com/mhonert/velvet-chess/releases/download/v8.1.1/velvet-v8.1.1-x86_64-avx2 \
    /usr/local/bin/velvet

ENTRYPOINT ["/usr/local/bin/velvet"]
