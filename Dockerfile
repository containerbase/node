# renovate: datasource=node-version depName=node versioning=node
ARG NODE_VERSION=24.23.0

FROM ghcr.io/containerbase/base:15.1.8@sha256:e85287fed1d87040b32d48e9dc2fd470b6f4104fc5ab79834ed6b486affedfdc

ARG NODE_VERSION

RUN set -ex; \
  if dpkg --compare-versions "${NODE_VERSION}" ge 25.0.0; then install-apt libatomic1; fi; \
  true

RUN install-tool node

LABEL org.opencontainers.image.source="https://github.com/containerbase/node" \
      org.opencontainers.image.version="${NODE_VERSION}"

USER 12021
