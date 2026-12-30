#! /bin/bash

set -euo pipefail
source set-envars.sh

if [ $COMPUTE_MODE -eq "CUDA" ]; then
    # https://developer.nvidia.com/cuda-downloads?target_os=Linux&target_arch=x86_64&Distribution=Debian
    sudo wget --quiet ${CUDA_REPO_URL};
    sudo dpkg -i ${CUDA_REPO_PACKAGE};
    sudo apt-get update -qq;
    sudo apt-get -qqy install cuda-nvcc-${CUDA_VERSION};

fi

# Terra from source
mkdir --parents $HOME/Projects; cd $HOME/Projects
if [ ! -d terra ]; then
    git clone --quiet --recurse-submodules \
        --branch ${TERRA_VERSION} \
        ${TERRA_URL}

fi

cd terra/build
PATH=${LLVM_PATH}:${PATH} cmake -Wno-author ..
/usr/bin/time make --jobs=$(nproc)
sudo make install
make clean
