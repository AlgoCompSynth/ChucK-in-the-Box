#! /bin/bash

set -euo pipefail
source ./set-envars.sh

echo ""
echo "Checking machine type"
if [ "$(uname --machine)" = "aarch64" ]; then
    export arch="arm64/v8"

elif [ "$(uname --machine)" = "x86_64" ]; then
    export arch="amd64"

else
    echo "$(uname --machine) is not supported - exiting!"
    exit 254

fi
echo "arch: $arch"

NVIDIA_FLAGS=$(gpu_check ${arch})
echo "NVIDIA_FLAGS: $NVIDIA_FLAGS"
sleep 5
podman container run \
    --detach \
    --hostname "${BASE_NAME}-${arch}" \
    --name "${BASE_NAME}-${arch}" \
    --network host \
    --replace \
    ${NVIDIA_FLAGS} \
    ${SECURITY_FLAGS} \
    "${BASE_NAME}-${arch}" \
    /sbin/init

echo ""
podman container list
echo ""
podman image list

echo "Finished!"
