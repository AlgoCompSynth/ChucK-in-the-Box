#! /bin/bash

set -euo pipefail
source set-envars.sh

# function to do the actual work in the background
function build_image {
    export arch=$HOST_ARCH
    echo "arch: $arch"
   
    echo ""
    echo "Building ${BASE_NAME}-${arch}"
    echo "NVIDIA_FLAGS: $NVIDIA_FLAGS"
    podman image build \
        --arch=${arch} \
        --build-arg ADMIN_USER=${USER} \
        --build-arg ADMIN_FULLNAME="Administrator" \
        --build-arg LOCALE_STRING=${LANG} \
        --build-arg TIME_ZONE="$(timedatectl | grep 'Time zone' | sed 's/^.*zone: //' | sed 's/ .*$//')" \
        --pull=newer \
        --secret id=${PASSWD_ID},src=${PASSWD_FILE} \
        --tag "${BASE_NAME}-${arch}" \
        ${NVIDIA_FLAGS} \
        ${SECURITY_FLAGS} \
        .
        #--squash-all \
   
    echo ""
    podman image list
   
    echo "Finished!"
}

echo ""
echo "Checking host support"
if [ $HOST_ARCH = "unsupported" ]; then
    echo "Unsupported host $HOST_MNAME - exiting!"
    exit 255

fi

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
