#! /bin/bash

set -euo pipefail

# https://unsloth.ai/docs/new/studio/start
echo "Installing Linux ffmpeg"
sudo apt-get install -qqy --no-install-recommends ffmpeg
echo "Installing Unsloth Studio"
curl -fsSL https://unsloth.ai/install.sh | UNSLOTH_SKIP_AUTOSTART=1 sh
echo "Finished"
