# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.24.0

FROM ghcr.io/containerbase/base:15.1.22@sha256:fa28ab203fe8784bedf9d17af9d08d17b7686031f52c6088cac47e208412fde9

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
