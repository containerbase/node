# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.24.0

FROM ghcr.io/containerbase/base:15.1.60@sha256:d2c74a0f7a8723464979d6f546151d0c08805bab0a61a03b9b27587bb3673126

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
