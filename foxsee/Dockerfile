FROM rust:slim-trixie AS build

ADD --checksum=sha256:bda91c56572cd52417e5f42bfc34d8ffc995f00eb7527bc069e221c5a934f53a \
    https://github.com/buildingwheels/FoxSEE/archive/refs/tags/v8.2.0.tar.gz \
    /foxsee.tar.gz
RUN tar xzf /foxsee.tar.gz \
    && cd /FoxSEE-8.2.0 \
    && RUSTFLAGS="-C target-cpu=x86-64-v3" cargo build --release

FROM debian:trixie-slim
COPY --from=build /FoxSEE-8.2.0/target/release/foxsee /usr/local/bin/foxsee
ENTRYPOINT ["/usr/local/bin/foxsee"]
