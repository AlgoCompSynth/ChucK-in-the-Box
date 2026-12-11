
# you should not need to change anything below here
export LOGFILES=$HOME/Logfiles; mkdir --parents $LOGFILES
export PROJECTS=$HOME/Projects; mkdir --parents $PROJECTS
export LOCALBIN=$HOME/.local/bin; mkdir --parents $LOCALBIN

export CHUGINS_URL=https://github.com/ccrma/chugins.git
export CHUGINS_PATH=$PROJECTS/chugins
export CHUGINS_LIB_PATH=/usr/local/lib/chuck

export AMY_VERSION=1.2.224
export AMY_URL=https://github.com/shorepine/amy.git
export AMY_PATH=$PROJECTS/amy
export AMY_VENV=$HOME/amy_venv

export DEBIAN_FRONTEND=noninteractive
export LLVM_VERSION=19

export NPROC=$(nproc)
export RAM_KBYTES=$(grep 'MemTotal:' /proc/meminfo | sed 's/MemTotal:  *//' | sed 's/ .*$//')
if [[ "$RAM_KBYTES" -lt "750000" || "$NPROC" -lt "4" ]]
then
  export MAKE_PARALLEL_LEVEL="1"
  export CMAKE_PARALLEL_LEVEL="1"

else
  export MAKE_PARALLEL_LEVEL=$NPROC
  export CMAKE_PARALLEL_LEVEL=$NPROC

fi
