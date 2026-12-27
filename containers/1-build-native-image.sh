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

echo ""
echo "Getting administrator password"

while (true); do
    echo ""
    read -s -p "Enter new ${PASSWD_ID} - at least 12 characters: " first
    if [ "${#first}" -lt "12" ]; then
        echo ""
        echo "Password must be at least 12 characters - exiting!"
        exit 255

    fi

    echo ""
    read -s -p "Again: " second

    if [ "$first" = "$second" ]; then
        echo ""
        echo ""
        echo "Passwords match - saving Podman secret"
        echo "$first" > ${PASSWD_FILE}
        chmod go-rwx ${PASSWD_FILE}
        break

    fi

    echo ""
    echo "Passwords don't match - enter them again"

done

echo ""
echo "Building ${BASE_NAME}-${arch}"
NVIDIA_FLAGS=$(gpu_check ${arch})
echo "NVIDIA_FLAGS: $NVIDIA_FLAGS"
sleep 5
podman image build \
    --arch=${arch} \
    --build-arg ADMIN_USER=${USER} \
    --build-arg ADMIN_FULLNAME="Administrator" \
    --build-arg TIME_ZONE="$(timedatectl | grep 'Time zone' | sed 's/^.*zone: //' | sed 's/ .*$//')" \
    --env LLVM_VERSION=$LLVM_VERSION \
    --env LLVM_PATH=$LLVM_PATH \
    --format=docker \
    --pull=newer \
    --secret id=${PASSWD_ID},src=${PASSWD_FILE} \
    --tag "${BASE_NAME}-${arch}" \
    ${NVIDIA_FLAGS} \
    ${SECURITY_FLAGS} \
    --squash-all \
    .

echo ""
echo "Removing password file!"
rm "${PASSWD_FILE}"

echo ""
podman image list

echo "Finished!"
