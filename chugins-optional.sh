#! /usr/bin/env bash

set -eu

echo ""
echo "* ChuGins *"

source ./set_envars.sh
export LOGFILE=$LOGFILES/chugins-optional.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

./scripts/default-chugins.sh
./scripts/faust-chugin.sh

echo ""
echo "* Finished ChuGins *" | tee --append $LOGFILE
