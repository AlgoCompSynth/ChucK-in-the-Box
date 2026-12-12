#! /usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo ""
echo "** Agentic QEMU hosting **"

source ./set_envars.sh
export LOGFILE=$LOGFILES/agentic-qemu-hosting.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

echo "..Installing QEMU"
sudo apt-get install -qqy \
  qemu-block-extra \
  qemu-efi-aarch64 \
  qemu-system \
  qemu-user \
  qemu-utils \
  qemu-web-desktop \
  u-boot-qemu \
  >> $LOGFILE 2>&1

echo "..Installing Pi coding agent"
curl -fsSL https://pi.dev/install.sh | sh

echo "..Installing Goose coding agent"
curl -fsSL \
  https://github.com/aaif-goose/goose/releases/download/stable/download_cli.sh \
  | bash
echo "** Finished Agentic QEMU hosting **"
