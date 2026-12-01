#! /usr/bin/env bash

set -eu

echo ""
echo "** Base Packages **"

source ./set_envars.sh
export LOGFILE=$LOGFILES/base-packages.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

export DEBIAN_FRONTEND=noninteractive
sudo apt-get install -qqy --no-install-recommends \
  alsa-utils \
  apt-file \
  avahi-daemon \
  avahi-utils \
  bash-completion \
  build-essential \
  chuck \
  curl \
  faust \
  file \
  flac \
  git \
  libsox-fmt-alsa \
  libsox-fmt-mp3 \
  luajit \
  lynx \
  mp3splt \
  neovim \
  plocate \
  pmidi \
  ripgrep \
  sox \
  starship \
  time \
  tree \
  tmux \
  unzip \
  usbutils \
  wget \
  >> $LOGFILE 2>&1

echo "** Finished Base Packages **"
