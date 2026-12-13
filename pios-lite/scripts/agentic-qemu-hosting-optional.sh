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

# Configuration
# Unsloth Studio server
# 1. Generate a full access API key
# 2. Turn on "Switch model by request" in API settings
#
# Goose
# Configure provider: LM Studio
# 1. Paste the API key
# 2. Set the host to "http://<ip address>:8888"

echo "..Installing Goose coding agent"
curl -fsSL \
  https://github.com/aaif-goose/goose/releases/download/stable/download_cli.sh \
  | CONFIGURE=false bash

echo "** Finished Agentic QEMU hosting **"
