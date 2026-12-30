#! /bin/bash

set -euo pipefail
source set-envars.sh

export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -qqy --no-install-recommends \
    alsa-utils \
    apt-file \
    bash-completion \
    bison \
    bubblewrap \
    build-essential \
    ca-certificates \
    cmake \
    curl \
    dialog \
    fennel \
    file \
    flex \
    git \
    gnupg \
    htop \
    libasound2-dev \
    libcurl4-openssl-dev \
    libmicrohttpd-dev \
    libpam-systemd \
    libssl-dev \
    libsndfile1-dev \
    libzstd-dev \
    locales \
    locales-all \
    lsb-release \
    lua5.5 \
    luajit \
    lynx \
    man-db \
    neovim \
    nvtop \
    openssh-server \
    pkgconf \
    plocate \
    python3-dev \
    python3-venv \
    ripgrep \
    starship \
    sudo \
    systemd \
    time \
    tree \
    tmux \
    unzip \
    usbutils \
    wget \
    xdg-utils \
    zip \
    zlib1g-dev

wget --quiet https://apt.llvm.org/llvm.sh
chmod +x llvm.sh
./llvm.sh $LLVM_VERSION all
apt-get install -qqy \
    clang-${LLVM_VERSION}-doc \
    libomp-${LLVM_VERSION}-doc \
    llvm-${LLVM_VERSION}-doc
