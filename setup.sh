#!/bin/bash

ROOTDIR=$PWD
RUNSCRIPTDIR=$PWD/athena_run_scripts
source ~/.bashrc
alias setupATLAS="setupATLAS -2"
#setupATLAS -2
source ftagphysvalhelpers/misc/helper_scripts/define_commands.sh
source lib/protolib.sh
ruciosetup

# For scptoweb
# --Change it to your username
USERNAME=ywng


