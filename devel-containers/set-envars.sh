# You should not need to change any of these!

# Pinned versions
export LLVM_VERSION=22
export LLVM_PATH=/usr/lib/llvm-$LLVM_VERSION/bin

export FAUST_VERSION=2.95.5
export FAUST_URL=https://github.com/grame-cncm/faust.git

export CHUCK_VERSION=chuck-1.5.5.9
export CHUCK_URL=https://github.com/ccrma/chuck.git
export CHUGINS_URL=https://github.com/ccrma/chugins.git

export CUDA_REPO_PACKAGE="cuda-keyring_1.1-1_all.deb"
export CUDA_REPO_URL="https://developer.download.nvidia.com/compute/cuda/repos/debian13/x86_64/${CUDA_REPO_PACKAGE}"
export CUDA_VERSION="13-3"

export TERRA_VERSION=release-1.2.2
export TERRA_URL=https://github.com/terralang/terra.git

export AMY_VERSION=1.2.241
export AMY_URL=https://github.com/shorepine/amy.git
export AMY_PATH=$HOME/Projects/amy
export AMY_VENV=$HOME/amy_venv

# names for passing administrator password semi-securely
export PASSWD_ID=ADMIN_PASSWD
export PASSWD_FILE=/tmp/${PASSWD_ID}

# Host environment
export HOST_MNAME=$(uname --machine)
if [ $HOST_MNAME = "x86_64" ]; then
    export HOST_ARCH="amd64";

elif [ $HOST_MNAME = "aarch64" ]; then
    export HOST_ARCH="arm64";

else
    export HOST_ARCH="unsupported";

fi

## Compute mode
### Only x86_64 can be CUDA
if [ ! $HOST_MNAME = "x86_64" ]; then
    export COMPUTE_MODE=CPU;

### CUDA requires NVIDIA Container Toolkit
elif [ "$(which nvidia-ctk 2> /dev/null | wc -l)" -eq "0" ]; then
    export COMPUTE_MODE=CPU;

### CUDA requires at least one GPU
elif [ "$(nvidia-ctk cdi list 2> /dev/null | grep gpu | wc -l)" -eq "0" ]; then
    export COMPUTE_MODE=CPU;

else
    export COMPUTE_MODE=CUDA;

fi

# Container settings
export BASE_NAME=chuck-in-the-box-dev
export SECURITY_FLAGS="--security-opt=label=disable"

if [ $COMPUTE_MODE = "CUDA" ]; then
    export NVIDIA_FLAGS="--device=nvidia.com/gpu=all";

else
    export NVIDIA_FLAGS="";

fi
