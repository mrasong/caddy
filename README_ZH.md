# Caddy 多 DNS 模块 Docker 镜像

[English](README.md) | 简体中文

基于官方默认 `caddy:<version>` 镜像构建的多架构（`linux/amd64`、`linux/arm64`）Docker 镜像，集成以下 11 个轻量级 DNS-01 证书验证模块：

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

## 镜像地址与标签

```bash
# GitHub Container Registry
docker pull ghcr.io/mrasong/caddy:latest

# Docker Hub
docker pull mrasong/caddy:latest
```

- `latest`：最新稳定版 Caddy
- `2.11`：对应次版本号的最新补丁版
- `2.11.9`：固定具体版本号

GitHub Actions 每天自动检测上游 `caddyserver/caddy` Release，待官方 Docker 镜像发布后自动编译并同步推送到 GHCR 和 Docker Hub，同时也支持在 Actions 页面通过 `workflow_dispatch` 手动触发指定版本构建。

## 快速使用

参考 `examples/` 目录下的完整示例：

- [`examples/docker-compose.yml`](examples/docker-compose.yml)
- [`examples/Caddyfile`](examples/Caddyfile)
- [`examples/.env.example`](examples/.env.example)

修改配置后热重载：

```bash
docker exec -w /etc/caddy caddy caddy reload
```

## 本地构建与校验

```bash
just verify
```
