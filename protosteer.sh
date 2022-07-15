#!/bin/bash
#TODO make function run command

run_date=Rel22_15-07-22

task_name=task1A
sample=ZPrime

file1=ref1
reco_tag1=s3822_r13558_p5061_p5062_p5063

file2=ref2
reco_tag2=s3822_r13559_p5061_p5062_p5063


# source setup
echo "source setup script"
echo "Press enter to continue."
read
source ../../../ftagphysvalhelpers/misc/helper_scripts/define_commands.sh

echo ruciosetup
echo "Press enter to continue."
read
ruciosetup

(echo makesubdirs $file1 $file2
echo "Press enter to continue."
read
makesubdirs $file1 $file2
)

(
echo cprunscript $sample
echo "Press enter to continue."
read
cprunscript $sample
)

(
echo ruciodownload $sample $reco_tag1 $file1
echo "Press enter to continue."
read
ruciodownload $sample $reco_tag1 $file1
)

(
echo ruciodownload $sample $reco_tag2 $file2
echo "Press enter to continue."
read
ruciodownload $sample $reco_tag2 $file2
)

(
echo applymerging $file1 $file2
echo "Press enter to continue."
read
applymerging $file1 $file2
)

(
echo makewebdisplay $file1 $file2
echo "Press enter to continue."
read
makewebdisplay $file1 $file2
)

(
echo makeROCcurvos; makeROCcurves_VRTrack $sample
echo "Press enter to continue."
read
makeROCcurves; makeROCcurves_VRTrack $sample
)

(
echo cptoweb ${run_date} ${task_name}_${sample}
echo "Press enter to continue."
read
cptoweb ${run_date} ${task_name}_${sample}
)

function run_command( call_command=echo, desc="", run_in_subshell=false ){
#subshell
# $($2 $line)

#direct calling of command
}
