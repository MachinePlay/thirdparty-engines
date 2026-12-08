FROM debian:trixie-slim

ADD --checksum=sha256:3940a8473b88553432d8e660e15679a491a22a1b7b58a8908abfc20c50faa584 --chmod=755 \
    https://github.com/Mk-Chan/Teki/releases/download/v1.0/Teki1_linux64 \
    /usr/local/bin/teki

ENTRYPOINT ["/usr/local/bin/teki"]
