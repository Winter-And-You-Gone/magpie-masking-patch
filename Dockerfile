# Thin wrapper: clones upstream yetone/magpie at MAGPIE_VERSION, applies the
# local masking-remote patch, and builds via upstream's exact Dockerfile.
ARG MAGPIE_VERSION=v0.1.7929
FROM golang:1.26-alpine AS patched
RUN apk add --no-cache git
ARG MAGPIE_VERSION
WORKDIR /src
RUN git clone --depth 1 --branch "${MAGPIE_VERSION}" https://github.com/yetone/magpie.git .
COPY magpie-v0.1.7929-masking-remote.patch /tmp/patch.diff
RUN git apply --check /tmp/patch.diff && git apply /tmp/patch.diff
