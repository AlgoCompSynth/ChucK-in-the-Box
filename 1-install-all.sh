#! /usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

echo ""
echo "* Install All *"

source ./set_envars.sh

echo ""
echo "..Binary installs"
time ./scripts/upgrade-system.sh
time ./scripts/base-packages.sh
time ./scripts/terminal-setup.sh

echo ""
echo "..Source installs"
time ./scripts/default-chugins.sh
time ./scripts/faust-chugin.sh
time ./scripts/python-amy-module.sh

echo ""
echo "Copying status query scripts to $LOCALBIN"
cp \
  ./scripts/list-alsa-cards.sh \
  ./scripts/pipewire-doc.sh \
  ./scripts/probe-ChucK.sh \
  ./scripts/wireplumber-doc.sh \
  $LOCALBIN


echo "Updating apt-file database"
sudo apt-file update > /dev/null

echo "Updating locate database"
sudo updatedb > /dev/null

echo ""
echo ""
echo "Install completed - reboot"
echo ""
echo "* Finished Install All *"
