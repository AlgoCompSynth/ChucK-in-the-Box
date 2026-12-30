#! /bin/bash

set -euo pipefail
source set-envars.sh

# Faust from source
if [ ! -d faust ]; then
    git clone --quiet --recurse-submodules \
        --branch ${FAUST_VERSION} \
        ${FAUST_URL}

fi

cd faust
PATH=${LLVM_PATH}:${PATH} /usr/bin/time make --jobs=$(nproc) most
make install
make clean
