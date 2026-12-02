# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.23.0

FROM ghcr.io/containerbase/base:15.1.4@sha256:5c1bcf1a9aa80b84d0d5ae1f1cec8fa1d68d6f3736f073fe352dde0e272ca207

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
