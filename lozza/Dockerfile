FROM debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends nodejs \
    && rm -rf /var/lib/apt/lists/*
ADD --checksum=sha256:36feb6a0614fd66148d454131371bd2e5d78d326c3cd10aca0e26483b3d213e1 \
    https://github.com/op12no2/lozza/releases/download/v11.0/lozza11.0.js \
    /opt/lozza/lozza.js

ENTRYPOINT ["node", "/opt/lozza/lozza.js"]
