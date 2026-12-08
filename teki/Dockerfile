FROM debian:trixie-slim

ADD --checksum=sha256:3bc7b46418643946fd9d740e5f6f32c2985c83cd82cb8bd575b7fd7e8708a1fd --chmod=755 \
    https://github.com/Mk-Chan/Teki/releases/download/v2.0/Teki2_Linux64 \
    /usr/local/bin/teki

ENTRYPOINT ["/usr/local/bin/teki"]
