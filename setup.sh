#!/bin/bash

# --Change it to your username
export USERNAME=ywng

ROOTDIR=$PWD
RUNSCRIPTDIR=$PWD/athena_run_scripts
source ~/.bashrc
setupATLAS -2
source lib/util.sh
source lib/runlib.sh
ruciosetup

# For scp/rucio


