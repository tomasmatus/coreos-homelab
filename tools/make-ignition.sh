#!/bin/bash

set -eux

REPO_ROOT=$(git rev-parse --show-toplevel)
BUTANE_PATH=${REPO_ROOT}/butane
FILENAME=fcos-ignition

if command -v podman >/dev/null 2>&1; then
  RUNTIME=podman
elif command -v docker >/dev/null 2>&1; then
  RUNTIME=docker
else
  echo "error: neither podman nor docker found" >&2
  exit 1
fi

RUN_ARGS=(--interactive --rm --volume "${BUTANE_PATH}:/pwd" --workdir /pwd)
if [ "${RUNTIME}" = podman ]; then
  RUN_ARGS+=(--security-opt label=disable)
fi

"${RUNTIME}" run "${RUN_ARGS[@]}" \
  quay.io/coreos/butane:release \
  \
  --files-dir ./ --pretty \
  --strict ./${FILENAME}.yaml > ${BUTANE_PATH}/${FILENAME}.ign
