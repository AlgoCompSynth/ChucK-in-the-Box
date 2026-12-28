export LLVM_VERSION=22
export LLVM_PATH=/usr/lib/llvm-$LLVM_VERSION/bin
export LOCALE_STRING="en_US.UTF-8"

export PASSWD_ID=ADMIN_PASSWD
export PASSWD_FILE=/tmp/${PASSWD_ID}
export BASE_NAME=chuck-in-the-box-dev
export SECURITY_FLAGS="--security-opt=label=disable"

function gpu_check {

    # test for amd64 container
    if [ "${1}" != "amd64" ]; then
        echo ""; return 0

    fi

    # test for x86_64 host
    if [ "$(uname --machine)" != "x86_64" ]; then
        echo ""; return 0

    fi

    # test for NVIDIA Container Toolkit
    if [ "$(which nvidia-ctk 2> /dev/null | wc -l)" -eq "0" ]; then
        echo ""; return 0

    fi

    # test for GPUs
    if [ "$(nvidia-ctk cdi list 2> /dev/null | grep gpu | wc -l)" -eq "0" ]; then
        echo ""; return 0

    fi

    echo "--device=nvidia.com/gpu=all"; return 0

}
