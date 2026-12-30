#! /bin/bash

set -euo pipefail

# https://docs.mistral.ai/vibe/code/cli
echo "Installing Mistral Vibe CLI"
curl -LsSf https://mistral.ai/vibe/install.sh | bash
echo "Finished"
