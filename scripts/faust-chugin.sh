#! /usr/bin/env bash

set -eu

echo ""
echo "** Faust ChuGin **"

source ./set_envars.sh
export LOGFILE=$LOGFILES/faust-chugin.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

echo "Prepending LLVM $LLVM_VERSION binaries to PATH"
export PATH=/usr/lib/llvm-${LLVM_VERSION}/bin:$PATH

pushd $CHUGINS_PATH/Faust > /dev/null
  echo "Building Faust ChuGin" | tee --append $LOGFILE
  /usr/bin/time make --jobs=$MAKE_PARALLEL_LEVEL linux \
    >> $LOGFILE 2>&1
  echo "Installing Faust ChuGin" | tee --append $LOGFILE
  sudo cp Faust.chug $CHUGINS_LIB_PATH/
popd > /dev/null

echo "** Finished Faust ChuGin **" | tee --append $LOGFILE
