#! /bin/bash

set -euo pipefail

# https://unsloth.ai/docs/new/studio/start
echo "Installing Unsloth Studio"
curl -fsSL https://unsloth.ai/install.sh | UNSLOTH_SKIP_AUTOSTART=1 sh
echo "Finished"
