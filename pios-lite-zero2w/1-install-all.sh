#! /usr/bin/env bash

set -euo pipefail

echo ""
echo "* Install All *"

pushd ./installers > /dev/null
    echo ""
    echo "..Binary installs"
    time ./upgrade-system.sh
    time ./base-packages.sh
    time ./terminal-setup.sh

    echo ""
    echo "..Source installs"
    time ./chugins.sh
    time ./python-amy-module.sh

popd > /dev/null

echo ""
echo "Copying status query scripts to ${HOME}/.local/bin"
cp utilities/*.sh ${HOME}/.local/bin

echo "Updating apt-file database"
sudo apt-file update > /dev/null

echo "Updating locate database"
sudo updatedb > /dev/null

echo ""
echo ""
echo "Install completed - reboot"
echo ""
echo "* Finished Install All *"
