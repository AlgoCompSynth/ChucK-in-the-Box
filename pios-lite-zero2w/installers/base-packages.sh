#! /usr/bin/env bash

set -euo pipefail

echo ""
echo "** Base Packages **"

source ./set_envars.sh
export LOGFILE=${LOGFILES}/base-packages.log
echo "LOGFILE: ${LOGFILE}"
rm --force ${LOGFILE}

export DEBIAN_FRONTEND=noninteractive
sudo apt-get install -qqy --no-install-recommends \
    alsa-utils \
    apt-file \
    avahi-daemon \
    avahi-utils \
    bash-completion \
    bluez-alsa-utils \
    build-essential \
    chuck \
    curl \
    faust \
    file \
    flac \
    fluidsynth \
    git \
    libasound2-dev \
    libfaust-static \
    libpipewire-0.3-common \
    libsox-fmt-alsa \
    libsox-fmt-mp3 \
    libspa-0.2-bluetooth \
    libssl-dev \
    luajit \
    lynx \
    mp3splt \
    neovim \
    pipewire-alsa \
    pipewire-doc \
    pipewire-jack \
    pipewire-pulse \
    plocate \
    pmidi \
    pulseaudio-utils \
    python3-dev \
    python3-venv \
    ripgrep \
    rtkit \
    sox \
    starship \
    time \
    tree \
    tmux \
    unzip \
    usbutils \
    wget \
    wireplumber \
    wireplumber-doc \
    xdg-utils \
    zlib1g-dev \
    >> ${LOGFILE} 2>&1

echo "** Finished Base Packages **"
