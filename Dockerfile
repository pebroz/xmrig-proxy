FROM docker.io/lsiobase/ubuntu:amd64-noble

# set version label
ARG BUILD_DATE
ARG XMRIG_PROXY_VERSION=v6.27.0
LABEL build_version="xmrig-proxy ${XMRIG_PROXY_VERSION} build-date:- ${BUILD_DATE}"
LABEL maintainer="tech@cellfi.sh"

ARG DEBIAN_FRONTEND=noninteractive
RUN   apt-get update && apt-get install -y -qq git build-essential cmake libuv1-dev uuid-dev libmicrohttpd-dev libssl-dev
RUN   git clone --depth 1 --branch ${XMRIG_PROXY_VERSION} https://github.com/xmrig/xmrig-proxy.git xmrig-proxy-dev && \
      cd xmrig-proxy-dev && \
      sed -i -E 's/(kDefaultDonateLevel|kMinimumDonateLevel) = [0-9]+;/\1 = 0;/' src/donate.h && \
      mkdir build && cd build && \
      cmake .. -DCMAKE_BUILD_TYPE=Release -DUV_LIBRARY=/usr/lib/x86_64-linux-gnu/libuv.a && \
      make -j"$(nproc)" && mv xmrig-proxy / && cd ../../ && rm -rf xmrig-proxy-dev
RUN   apt-get purge -y git build-essential cmake && apt-get autoremove -y && rm -rf /var/lib/apt/lists/**
WORKDIR    /
ENTRYPOINT ["./xmrig-proxy", "--donate-level=0"]

EXPOSE 3333/tcp
EXPOSE 5555/tcp
