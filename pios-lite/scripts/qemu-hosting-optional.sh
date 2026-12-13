#! /usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo ""
echo "** QEMU hosting **"

source ./set_envars.sh
export LOGFILE=$LOGFILES/qemu-hosting.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

echo "..Installing QEMU"
sudo apt-get install -qqy \
  qemu-block-extra \
  qemu-efi-aarch64 \
  qemu-system \
  qemu-user \
  qemu-utils \
  u-boot-qemu \
  >> $LOGFILE 2>&1

echo "** Finished QEMU hosting **"
