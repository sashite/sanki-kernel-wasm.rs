#!/usr/bin/env sh
# The pinned build (build/Dockerfile): the module and its digest in dist/.
#
#   build/build.sh
#
# Requires Docker with BuildKit — and, on a machine that is not x86_64, an
# emulation of linux/amd64 the Rust compiler runs under (the build pins its
# platform: build/Dockerfile). The digest printed is the value of the `x` tag
# of the Rule System event that names this build (kind 3417), and the one
# build/sanki.wasm.sha256 records:
#
#   (cd dist && sha256sum --check ../build/sanki.wasm.sha256)
set -eu
cd "$(dirname "$0")/.."
rm -rf dist
DOCKER_BUILDKIT=1 docker build \
  --file build/Dockerfile \
  --target artifact \
  --output type=local,dest=dist \
  .
printf 'module: dist/sanki.wasm\ndigest: %s\n' "$(cat dist/digest.txt)"
