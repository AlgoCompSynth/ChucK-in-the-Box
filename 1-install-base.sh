#! /usr/bin/env bash

set -eu

echo ""
echo "* Install Base *"

source ./set_envars.sh
export LOGFILE=$LOGFILES/1-install-base.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

./scripts/upgrade-system.sh
./scripts/base-packages.sh
./scripts/terminal-setup.sh
./scripts/probe-ChucK.sh

echo ""
echo "Copying status query scripts to $LOCALBIN"
cp \
  ./scripts/list-alsa-cards.sh \
  ./scripts/pipewire-doc.sh \
  ./scripts/probe-ChucK.sh \
  ./scripts/wireplumber-doc.sh \
  $LOCALBIN


echo "Updating apt-file database"
sudo apt-file update \
  >> $LOGFILE 2>&1

echo "Updating locate database"
sudo updatedb \
  >> $LOGFILE 2>&1

echo ""
echo ""
echo "Base ChucK and Faust install completed!"
echo "Enter 'bash -l' to enable the updated command line."
echo "Enter './chugins-optional.sh' to install the default and Faust ChuGins."
echo "Enter './pipewire-and-bluetooth-optional.sh' to install PipeWire,"
echo "emulated PulseAudio / JACK, and Bluetooth audio."
echo ""
echo "* Finished Install Base *" | tee --append $LOGFILE
