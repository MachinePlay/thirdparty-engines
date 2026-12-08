FROM debian:trixie-slim AS fetch

ADD --checksum=sha256:2936760632a70cdc7b55789ea14014235eac26d35ddb2afe114abd7059ffde94 \
    https://github.com/SFBdragon/Infrared2/releases/download/v2.0.2/infrared_linux_v2_0_2.tar.gz \
    /infrared.tar.gz
RUN mkdir /infrared && tar xzf /infrared.tar.gz -C /infrared

FROM debian:trixie-slim
COPY --from=fetch /infrared/infra /usr/local/bin/infrared
ENTRYPOINT ["/usr/local/bin/infrared"]
