#!/bin/bash

set -eux

BUTANE_PATH=$(git rev-parse --show-toplevel)/butane
FILENAME=fcos-ignition

podman run --interactive --rm \
  --security-opt label=disable \
  --volume ${BUTANE_PATH}:/pwd --workdir /pwd \
  quay.io/coreos/butane:release \
  \
  --files-dir ./ --pretty \
  --strict ./${FILENAME}.yaml > ${BUTANE_PATH}/${FILENAME}.ign
