# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.23.0

FROM ghcr.io/containerbase/base:15.1.9@sha256:f45aac052020da6eb8e7cbd1aef3b3e7e2d292fb3159fb35de9c9828b998258f

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
