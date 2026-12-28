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

podman container exec \
    --interactive \
    --tty \
    --user ${USER} \
    --workdir /home/${USER} \
    "${BASE_NAME}-${arch}" \
    /bin/bash

echo ""
echo "Finished!"
