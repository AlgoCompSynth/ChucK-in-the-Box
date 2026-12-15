#! /usr/bin/env bash

set -euo pipefail

echo ""
echo "* Build Arm Compute Library *"

echo ""
echo "Building image"
podman image build \
    --tag arm-compute-library \
    .

echo ""
echo "Running container"
podman container run \
    --name arm-compute-library \
    --replace \
    arm-compute-library:latest

echo ""
echo "Fetching logfile and tarball"
podman container cp \
    arm-compute-library:/ComputeLibrary/arm-compute-library.tar.xz .
podman container cp \
    arm-compute-library:/ComputeLibrary/build.log.gz .

echo ""
echo "* Finished Build Arm Compute Library *"
