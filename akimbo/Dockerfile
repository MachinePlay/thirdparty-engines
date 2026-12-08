FROM debian:trixie-slim

ADD --checksum=sha256:879c769035d948068512eb9de02c0f356727b6045e10b95ac813497ebd8d7eee --chmod=755 \
    https://github.com/jw1912/akimbo/releases/download/v1.0.0/akimbo-1.0.0-avx2 \
    /usr/local/bin/akimbo

ENTRYPOINT ["/usr/local/bin/akimbo"]
