#! /bin/bash

set -euo pipefail
source set-envars.sh

mkdir --parents $HOME/Projects; cd $HOME/Projects
if [ ! -d $AMY_PATH ]; then
    echo "Cloning $AMY_URL"
    git clone --quiet --recurse-submodules \
        --branch $AMY_VERSION \
        $AMY_URL

fi

cd $AMY_PATH
if [ ! -d $AMY_VENV ]; then
    echo "Creating Python virtual environment $AMY_VENV"
    python3 -m venv $AMY_VENV

fi

echo "Activating $AMY_VENV"
source $AMY_VENV/bin/activate

echo "Installing Python AMY module"
/usr/bin/time pip3 install .

echo "Deactivating $AMY_VENV"
deactivate
echo "Finished"
echo "'source $AMY_VENV/bin/activate' to activate it and use AMY"
