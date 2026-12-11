#! /usr/bin/env bash

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

echo ""
echo "** ChuGins **"

source ./set_envars.sh
export LOGFILE=$LOGFILES/chugins.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

export CHUGINS_VERSION=$(chuck --version 2>&1 | grep 'chuck version' | sed 's/^.*version: //' | sed 's/ ..*$//')
echo "CHUGINS_VERSION: $CHUGINS_VERSION"

pushd $PROJECTS > /dev/null
  echo "Cloning $CHUGINS_URL" | tee --append $LOGFILE
  rm -fr $CHUGINS_PATH
  /usr/bin/time git clone --recurse-submodules --branch chuck-$CHUGINS_VERSION $CHUGINS_URL \
    >> $LOGFILE 2>&1

popd > /dev/null

pushd $CHUGINS_PATH > /dev/null
  echo "Building default ChuGins" | tee --append $LOGFILE
  /usr/bin/time make --jobs=$MAKE_PARALLEL_LEVEL linux \
    >> $LOGFILE 2>&1
  echo "Installing default ChuGins" | tee --append $LOGFILE
  sudo make install \
    >> $LOGFILE 2>&1
popd > /dev/null

echo "Setting LLVM PATH"
export PATH=/usr/lib/llvm-${LLVM_VERSION}/bin:$PATH

pushd $CHUGINS_PATH/Faust > /dev/null
  echo "Building Faust ChuGin" | tee --append $LOGFILE
  /usr/bin/time make --jobs=$MAKE_PARALLEL_LEVEL linux \
    >> $LOGFILE 2>&1
  echo "Installing Faust ChuGin" | tee --append $LOGFILE
  sudo cp Faust.chug $CHUGINS_LIB_PATH/
popd > /dev/null

echo "** Finished ChuGins **" | tee --append $LOGFILE
