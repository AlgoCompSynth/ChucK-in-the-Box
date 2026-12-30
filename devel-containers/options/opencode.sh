#! /bin/bash

set -euo pipefail

# https://opencode.ai/terminal
echo "Installing OpenCode"
curl -fsSL https://opencode.ai/v2/install | bash
echo "Finished"
