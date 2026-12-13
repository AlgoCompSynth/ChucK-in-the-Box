#! /usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo ""
echo "** Terminal Setup **"

echo "Setting base configuration files"
mkdir --parents $HOME/.config
cp -rp configs/dot-config/* $HOME/.config/
cp ./configs/bash_aliases $HOME/.bash_aliases
cp ./configs/tmux.conf $HOME/.tmux.conf

echo "Setting starship activation"
if ! grep -qF 'eval "$(starship init bash)"' $HOME/.bashrc 2>/dev/null; then
  echo 'eval "$(starship init bash)"' >> $HOME/.bashrc
fi

# Configuration
# Unsloth Studio server
# 1. Generate a full access API key
# 2. Turn on "Switch model by request" in API settings
# 3. Start the server with visibility on your LAN
#
# Goose
# Configure provider: LM Studio
# 1. Paste the API key
# 2. Set the host to "http://<server ip address>:8888"

echo "..Installing Goose coding agent"
curl -fsSL \
  https://github.com/aaif-goose/goose/releases/download/stable/download_cli.sh \
  | CONFIGURE=false bash

echo "** Finished Terminal Setup **"
