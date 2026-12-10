#! /usr/bin/env bash

set -eu

echo ""
echo "** PipeWire and Bluetooth **"

source ./set_envars.sh
export LOGFILE=$LOGFILES/pipewire-and-bluetooth.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

export DEBIAN_FRONTEND=noninteractive
sudo apt-get install -qqy --no-install-recommends \
  bluez-alsa-utils \
  libpipewire-0.3-common \
  libspa-0.2-bluetooth \
  pipewire-alsa \
  pipewire-doc \
  pipewire-jack \
  pipewire-pulse \
  pulseaudio-utils \
  rtkit \
  wireplumber \
  wireplumber-doc \
  >> $LOGFILE 2>&1

echo "** Finished PipeWire and Bluetooth **"
