# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.23.0

FROM ghcr.io/containerbase/base:15.1.17@sha256:5c4ee5348ce6f532313f78b54cb86181ad918c0e1fb4629d707c37eb51d6a069

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
