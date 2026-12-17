FROM caddy:builder AS builder

RUN xcaddy build \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2 \
    --with github.com/WeidiDeng/caddy-cloudflare-ip \
    --with github.com/tuzzmaniandevil/caddy-dynamic-clientip@v1.0.5 \
    --with github.com/monobilisim/caddy-ip-list@99b5136d338f \
    --with github.com/hslatman/caddy-crowdsec-bouncer/http@v0.15.1 \
    --with github.com/hslatman/caddy-crowdsec-bouncer/appsec@v0.15.1 \
    --with golang.org/x/net/http2@v0.65.0 \
    --with github.com/klauspost/compress@v1.20.5

FROM caddy:latest

# The official image's Alpine packages (libssl3, busybox...) lag behind fixes Alpine already
# ships: upgrade them at every build (THINKSDEVO-224). REFRESH changes on every CI build (its
# tag), so the layer cache, keyed on the base images, never skips the upgrade.
ARG REFRESH=manual
RUN echo "refresh ${REFRESH}" >/dev/null && apk upgrade --no-cache

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

CMD ["caddy", "docker-proxy"]
