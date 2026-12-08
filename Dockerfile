FROM caddy:builder AS builder

RUN xcaddy build \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2 \
    --with github.com/WeidiDeng/caddy-cloudflare-ip \
    --with github.com/tuzzmaniandevil/caddy-dynamic-clientip@v1.0.5 \
    --with github.com/monobilisim/caddy-ip-list@99b5136d338f \
    --with github.com/hslatman/caddy-crowdsec-bouncer/http@v0.15.1 \
    --with github.com/hslatman/caddy-crowdsec-bouncer/appsec@v0.15.1 \
    --with golang.org/x/net/http2@v0.63.0

FROM caddy:latest

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

CMD ["caddy", "docker-proxy"]
