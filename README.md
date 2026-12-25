# XMRIG Proxy

Version v6.27.0 (dev donation disabled: donate level 0)

Usage example:
`docker run --restart unless-stopped -d -p 3333:3333 techcf/xmrig-proxy --coin=monero -o pool.xxx:5555 -u your-wallet-address -p x --bind 0.0.0.0:3333`

For running on unraid (add container/advanced settings). Only settings that differ from defaults are listed. Change command line to suit your config:

Name: **xmrig-proxy**
Repository: **techcf/xmrig-proxy**
Icon URL: https://raw.githubusercontent.com/pebroz/xmrig-proxy/master/xmrig-proxy-icon.png
Post Arguments: `--coin=monero --mode=simple -o xmr-eu.kryptex.network:7029 -u krxYRGNQKQ.cfhq -p x -b 0.0.0.0:3333 --tls-cert=/le-ssl/live/domain/fullchain.pem --tls-cert-key=/le-ssl/live/domain/privkey.pem --tls-bind=0.0.0.0:5555 --no-color --verbose`

Map two ports. E.g.: `80:80` and `443:443`
Map a drive for SSL certs. E.g.: `/le-ssl:/mnt/user/appdata/swag/etc/letsencrypt/`

Certs are made with swag, you'll find it in community apps.
## Build notes

The image is x86-64 only: the base image is `amd64-noble` and the Dockerfile links against the x86_64 libuv path. Always build for `linux/amd64`. To update xmrig-proxy, change `XMRIG_PROXY_VERSION` in the Dockerfile and use the new version as the tag below.

### Linux (podman)

```shell
podman build --format docker --build-arg BUILD_DATE=$(date -u +%Y-%m-%d) \
  -t docker.io/techcf/xmrig-proxy:v6.27.0 -t docker.io/techcf/xmrig-proxy:latest .
podman push docker.io/techcf/xmrig-proxy:v6.27.0
podman push docker.io/techcf/xmrig-proxy:latest
```

### macOS on Apple Silicon (colima + buildx)

Builds for x86-64 under emulation, so it's slower than a native build.

```shell
colima start
docker-buildx build --platform linux/amd64 --build-arg BUILD_DATE=$(date -u +%Y-%m-%d) \
  -t techcf/xmrig-proxy:v6.27.0 -t techcf/xmrig-proxy:latest . --push
```
