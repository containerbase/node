# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.24.0

FROM ghcr.io/containerbase/base:15.1.30@sha256:6e88e669c767a798e5f5abf5a543188275227d3d37052bfc92d9129b363763e3

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
