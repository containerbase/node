# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.24.0

FROM ghcr.io/containerbase/base:15.1.42@sha256:55bad2aab2c323eb7e3c72c344b33cc51fb2c991c043ea5207f5454c74ab6379

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
