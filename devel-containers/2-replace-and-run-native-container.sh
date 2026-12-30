#! /bin/bash

set -euo pipefail
source set-envars.sh

echo ""
echo "Checking host support"
if [ $HOST_ARCH = "unsupported" ]; then
    echo "Unsupported host $HOST_MNAME - exiting!"
    exit 255

fi

export arch=$HOST_ARCH
echo "arch: $arch"
echo "NVIDIA_FLAGS: $NVIDIA_FLAGS"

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
