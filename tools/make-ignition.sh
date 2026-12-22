#!/bin/bash

BUTANE_PATH=$(git rev-parse --show-toplevel)/butane
FILENAME=fcos-ignition

podman run --interactive --rm \
  --security-opt label=disable \
  --volume ${PWD}:/pwd --workdir /pwd \
  quay.io/coreos/butane:release \
  \
  --files-dir ${BUTANE_PATH}/ --pretty \
  --strict ${BUTANE_PATH}/${FILENAME}.yaml > ${BUTANE_PATH}/${FILENAME}.ign
