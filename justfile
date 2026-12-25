version := "2.11.9"
image := "mrasong/caddy:dev"

# Build local test image
build:
    docker build --build-arg CADDY_VERSION={{version}} -t {{image}} .

# Build and verify all DNS modules
verify: build
    docker run --rm {{image}} caddy version
    @docker run --rm {{image}} caddy list-modules | grep '^dns\.providers\.'

# Format example Caddyfile
fmt:
    docker run --rm -v "{{justfile_directory()}}/examples:/etc/caddy" {{image}} caddy fmt --overwrite /etc/caddy/Caddyfile
