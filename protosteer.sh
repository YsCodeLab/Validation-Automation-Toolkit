#!/bin/bash
#TODO make function run command
#TODO print out error messages

run_date=Rel22_protosteer

task_name=task1B
sample=Zprime

file1="ref2"
scope_tag1="valid1"
reco_tag1=s3822_r13559_p5061_p5062_p5063

file2="test"
scope_tag2="valid1"
reco_tag2=s3822_r13560_p5061_p5062_p5063

echo "sample: " $sample

if [ $sample == "ttbar" ]
    then DSID=601229
        echo "DSID set for ttbar"
elif [ $sample == "Zprime" ]
    then
        echo "DSID set for Zprime"
        DSID=801271
fi

echo "DSID: " $DSID

echo "===Initial Config==="
echo "run_date: " $run_date
echo "task_name: " $task_name
echo "sample: " $sample
echo "file1: " $file1
echo "reco_tag1" $reco_tag1
echo "file2: " $file2
echo "reco_tag2" $reco_tag2
echo "======================"
echo
echo "Press enter to continue."
read
#make a log file


# source setup
echo "---Running setup scripts---"

echo "---Setting up Athena---"
asetup Athena,22.0.32

echo "---Setting up helperscript commands---"
source ../../../ftagphysvalhelpers/misc/helper_scripts/define_commands.sh


echo "---Setting up rucio---"
echo "Running: \"ruciosetup\""
ruciosetup

(

echo "---Making subfolder in the task directory---"
echo "Running: \"makesubdirs $file1 $file2\""
echo "Press enter to continue."
read
makesubdirs $file1 $file2
)

(

echo "---Coping runscripts to the task directory---"
echo "Running: \"cprunscript $sample\""
echo cprunscript $sample
echo "Press enter to continue."
read
cprunscript $sample
)

(
echo "---Downloading $file1 sample from Rucio---"
echo "Running: \"ruciodownload $sample $reco_tag1 $scope_tag1 $file1\""
echo "Press enter to continue."
read
ruciodownload $sample $reco_tag1 $scope_tag1 $file1
)

(
echo "---Downloading $file2 sample from Rucio---"
echo "Running: \"ruciodownload $sample $reco_tag2 $scope_tag2 $file2\""
echo "Press enter to continue."
read
ruciodownload $sample $reco_tag2 $scope_tag2 $file2
)

(
echo "---Merging files downloaded from Rucio ---"
echo "Running: \"applymerging $file1 $file2\" "
echo "Press enter to continue."
read
applymerging $file1 $file2
)

(
echo "---Make plots and webdisplay ---"
echo "Running: \"makewebdisplay $file1 $file2\" "
echo "Press enter to continue."
read
makewebdisplay $file1 $file2
)

(
echo "---Making ROCcurves---"
echo "Running\"makeROCcurves; makeROCcurves_VRTrack $sample\" "
echo "Press enter to continue."
read
makeROCcurves $sample ; makeROCcurves_VRTrack $sample
)

(
echo "---Copying plots to atlas web---"
echo "Running: \"cptoweb ${run_date} ${task_name}_${sample}\" "
echo "Press enter to continue."
read
cptoweb ${run_date} ${task_name}_${sample}
)

#function run_command( call_command=echo, desc="", run_in_subshell=false ){
##subshell
## $($2 $line)
#
##direct calling of command
#}
