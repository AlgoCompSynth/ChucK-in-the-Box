#! /usr/bin/env bash

set -euo pipefail

echo ""
echo "** Probe ChucK **"

mkdir --parents $HOME/Logfiles
export LOGFILE=$HOME/Logfiles/probe-ChucK.log
echo "LOGFILE: $LOGFILE"
rm --force $LOGFILE

for driver in alsa jack pulse
do
    echo "" | tee --append $LOGFILE
    echo "pw-jack chuck --probe --driver:$driver" | tee --append $LOGFILE
    pw-jack chuck --probe --driver:$driver >> $LOGFILE 2>&1

done

echo "" | tee --append $LOGFILE
echo "chuck --chugin-probe" | tee --append $LOGFILE
chuck --chugin-probe >> $LOGFILE 2>&1

echo ""
echo ""
echo "Probe results have been saved in $LOGFILE"
echo ""
echo ""

echo "** Finished Probe ChucK **" | tee --append $LOGFILE
