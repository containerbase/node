# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.24.0

FROM ghcr.io/containerbase/base:15.1.73@sha256:c1505246f77b2e288a4e0950ac14153be44e422abdb0be3f169ed321dc580063

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
