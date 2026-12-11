#! /usr/bin/env bash

set -eu

echo ""
echo "* Install Base *"

source ./set_envars.sh
export LOGFILE=$LOGFILES/1-install-base.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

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
sudo apt-file update \
  >> $LOGFILE 2>&1

echo "Updating locate database"
sudo updatedb \
  >> $LOGFILE 2>&1

echo ""
echo ""
echo "Install completed - reboot"
echo ""
echo "* Finished Install Base *" | tee --append $LOGFILE
