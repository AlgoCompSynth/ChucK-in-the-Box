#! /bin/bash

set -euo pipefail
source ./set-envars.sh

# function to do the actual work in the background
function build_image {
    echo ""
    echo "Checking machine type"
    if [ "$(uname --machine)" = "aarch64" ]; then
        export arch="arm64/v8"

    elif [ "$(uname --machine)" = "x86_64" ]; then
        export arch="amd64"
   
    else
        echo "$(uname --machine) is not supported - exiting!"
        exit 255
   
    fi
    echo "arch: $arch"
   
    echo ""
    echo "Building ${BASE_NAME}-${arch}"
    NVIDIA_FLAGS=$(gpu_check ${arch})
    echo "NVIDIA_FLAGS: $NVIDIA_FLAGS"
    sleep 5
    podman image build \
        --arch=${arch} \
        --build-arg ADMIN_USER=${USER} \
        --build-arg ADMIN_FULLNAME="Administrator" \
        --build-arg LOCALE_STRING=${LOCALE_STRING} \
        --build-arg TIME_ZONE="$(timedatectl | grep 'Time zone' | sed 's/^.*zone: //' | sed 's/ .*$//')" \
        --env LLVM_VERSION=$LLVM_VERSION \
        --env LLVM_PATH=$LLVM_PATH \
        --pull=newer \
        --secret id=${PASSWD_ID},src=${PASSWD_FILE} \
        --tag "${BASE_NAME}-${arch}" \
        ${NVIDIA_FLAGS} \
        ${SECURITY_FLAGS} \
        --squash-all \
        .
   
    echo ""
    podman image list
   
    echo "Finished!"
}

echo "Checking administrator password file"
if [ ! -f ${PASSWD_FILE} ]; then
    echo "No administrator password file - exiting!"
    exit 1;

fi

mkdir --parents $HOME/Logfiles
export LOGFILE=$HOME/Logfiles/build-native-image.log
echo "Starting background image build - logfile is ${LOGFILE}"
time build_image > $LOGFILE 2>&1 &
echo "Started"
