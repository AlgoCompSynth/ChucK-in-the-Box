#! /usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo ""
echo "** Terminal Setup **"

echo "Creating \$HOME/.local/bin"
mkdir --parents $HOME/.local/bin

echo "Setting base configuration files"
mkdir --parents $HOME/.config
cp -rp configs/dot-config/* $HOME/.config/
cp ./configs/bash_aliases $HOME/.bash_aliases
cp ./configs/tmux.conf $HOME/.tmux.conf

echo "Setting starship activation"
if ! grep -qF 'eval "$(starship init bash)"' $HOME/.bashrc 2>/dev/null; then
  echo 'eval "$(starship init bash)"' >> $HOME/.bashrc
fi

echo "** Finished Terminal Setup **"
