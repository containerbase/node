# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.23.0

FROM ghcr.io/containerbase/base:15.1.6@sha256:930add9874c0f1b71b20b82c6d65f34dc3697e00111ac43f5601d46645feee81

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
