FROM debian:trixie-slim

ADD --checksum=sha256:5060bda0458dd63ebdd38ee12eb411a37c2863c4193876982be2ce07cd6b0038 --chmod=755 \
    https://github.com/dede1751/carp/releases/download/v3.0.1/carp-v3.0.1-linux-x86_64-V3 \
    /usr/local/bin/carp

ENTRYPOINT ["/usr/local/bin/carp"]
