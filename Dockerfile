# syntax=docker/dockerfile:1
ARG CADDY_VERSION=2.11.9

FROM --platform=$BUILDPLATFORM caddy:${CADDY_VERSION}-builder AS builder

ARG TARGETOS
ARG TARGETARCH

RUN CGO_ENABLED=0 GOOS=${TARGETOS} GOARCH=${TARGETARCH} \
    xcaddy build \
    --output /usr/bin/caddy \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/caddy-dns/tencentcloud \
    --with github.com/caddy-dns/alidns \
    --with github.com/caddy-dns/huaweicloud \
    --with github.com/caddy-dns/acmedns \
    --with github.com/caddy-dns/porkbun \
    --with github.com/caddy-dns/duckdns \
    --with github.com/caddy-dns/digitalocean \
    --with github.com/caddy-dns/namecheap \
    --with github.com/caddy-dns/vultr \
    --with github.com/caddy-dns/godaddy

FROM caddy:${CADDY_VERSION}

LABEL org.opencontainers.image.description="Caddy with multiple DNS-01 ACME provider modules" \
      org.opencontainers.image.licenses="Apache-2.0"

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
