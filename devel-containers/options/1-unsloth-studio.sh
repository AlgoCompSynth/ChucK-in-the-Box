#! /bin/bash

set -euo pipefail
source set-envars.sh

echo "Checking COMPUTE_MODE"
if [ ! $COMPUTE_MODE = "CUDA" ]; then
    echo "COMPUTE_MODE: $COMPUTE_MODE"
    echo "Only COMPUTE_MODE = CUDA is supported for Unsloth Studio - exiting"
    exit 1

fi

# https://unsloth.ai/docs/new/studio/start
echo "Installing Linux ffmpeg"
sudo apt-get install -qqy --no-install-recommends ffmpeg
echo "Installing Unsloth Studio"
curl -fsSL https://unsloth.ai/install.sh | UNSLOTH_SKIP_AUTOSTART=1 sh
echo "Finished"
