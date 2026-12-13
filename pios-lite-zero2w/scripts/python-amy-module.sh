#! /usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo ""
echo "** Python AMY module **"

source ./set_envars.sh
export LOGFILE=$LOGFILES/python-amy-module.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

pushd $PROJECTS > /dev/null
  if [ ! -d $AMY_PATH ]
  then
    echo "Cloning $AMY_URL" | tee --append $LOGFILE
    /usr/bin/time git clone --branch $AMY_VERSION $AMY_URL \
      >> $LOGFILE 2>&1

  fi

popd > /dev/null

pushd $AMY_PATH > /dev/null
  if [ ! -d $AMY_VENV ]
  then
    echo ""
    echo "Creating Python virtual environment $AMY_VENV"
    echo "'source $AMY_VENV/bin/activate' to activate it and use AMY"
    echo ""
    python3 -m venv $AMY_VENV

  fi

  echo "Activating $AMY_VENV"
  source $AMY_VENV/bin/activate

  echo "Installing Python AMY module" | tee --append $LOGFILE
  /usr/bin/time pip3 install . \
    >> $LOGFILE 2>&1

  echo "Deactivating $AMY_VENV"
  deactivate

popd > /dev/null

echo "** Finished Python AMY module **" | tee --append $LOGFILE
