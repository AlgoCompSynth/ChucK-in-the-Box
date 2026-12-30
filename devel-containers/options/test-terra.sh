#! /bin/bash

set -euo pipefail
source set-envars.sh

cd $HOME/Projects/terra/tests
/usr/bin/time terra run
