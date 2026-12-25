# Caddy Multi-DNS Docker Image

English | [简体中文](README_ZH.md)

Multi-architecture (`linux/amd64`, `linux/arm64`) Docker image based on the official `caddy:<version>` image, bundled with 11 lightweight DNS-01 ACME challenge modules:

- `dns.providers.cloudflare` (`github.com/caddy-dns/cloudflare`)
- `dns.providers.tencentcloud` (`github.com/caddy-dns/tencentcloud`)
- `dns.providers.alidns` (`github.com/caddy-dns/alidns`)
- `dns.providers.huaweicloud` (`github.com/caddy-dns/huaweicloud`)
- `dns.providers.acmedns` (`github.com/caddy-dns/acmedns`)
- `dns.providers.porkbun` (`github.com/caddy-dns/porkbun`)
- `dns.providers.duckdns` (`github.com/caddy-dns/duckdns`)
- `dns.providers.digitalocean` (`github.com/caddy-dns/digitalocean`)
- `dns.providers.namecheap` (`github.com/caddy-dns/namecheap`)
- `dns.providers.vultr` (`github.com/caddy-dns/vultr`)
- `dns.providers.godaddy` (`github.com/caddy-dns/godaddy`)

## Image & Tags

```bash
# GitHub Container Registry
docker pull ghcr.io/mrasong/caddy:latest

# Docker Hub
docker pull mrasong/caddy:latest
```

- `latest`: Latest stable Caddy release
- `2.11`: Latest patch release for the minor version
- `2.11.9`: Pinned exact Caddy version

GitHub Actions checks upstream `caddyserver/caddy` releases daily and automatically builds and pushes new versions to both GHCR and Docker Hub once the official Docker images are available. Manual builds for specific versions are also supported via `workflow_dispatch`.

## Quick Start

See the `examples/` directory for ready-to-use templates:

- [`examples/docker-compose.yml`](examples/docker-compose.yml)
- [`examples/Caddyfile`](examples/Caddyfile)
- [`examples/.env.example`](examples/.env.example)

Reload Caddy configuration without downtime:

```bash
docker exec -w /etc/caddy caddy caddy reload
```

## Local Build & Verification

```bash
just verify
```
