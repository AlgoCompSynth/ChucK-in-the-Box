#! /usr/bin/env bash

set -eu

echo ""
echo "* Install All *"

source ./set_envars.sh
export LOGFILE=$LOGFILES/1-install-all.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

./scripts/upgrade-system.sh
./scripts/base-packages.sh
./scripts/terminal-setup.sh
./scripts/default-chugins.sh
./scripts/faust-chugin.sh

echo ""
echo "Copying status query scripts to $LOCALBIN"
cp \
  ./scripts/list-alsa-cards.sh \
  ./scripts/open-issue.sh \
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
echo "* Finished Install All *" | tee --append $LOGFILE
