#! /bin/bash

set -euo pipefail
source set-envars.sh

# ChucK from source
cd /usr/local/src/
if [ ! -d chuck ]; then
    git clone --quiet --recurse-submodules \
        --branch ${CHUCK_VERSION} \
        ${CHUCK_URL}

fi

cd chuck/src
PATH=${LLVM_PATH}:${PATH} /usr/bin/time make --jobs=$(nproc) linux-alsa
make install
make clean

# ChuGins from source
cd /usr/local/src/
if [ ! -d chugins ]; then
    git clone --quiet --recurse-submodules \
        --branch ${CHUCK_VERSION} \
        ${CHUGINS_URL}

fi

cd chugins
PATH=${LLVM_PATH}:${PATH} /usr/bin/time make --jobs=$(nproc) linux
make install
make clean

cd Faust
PATH=${LLVM_PATH}:${PATH} /usr/bin/time make --jobs=$(nproc) linux
make install
make clean
