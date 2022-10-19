#!/bin/bash

Run_setupAthena(){
echo "---Setting up Athena---"
echo $1
echo "asetup Athena,$1"
asetup Athena,$1
}

Run_setupRucio(){
echo "---Setting up rucio---"
echo "Running: \"ruciosetup\""
ruciosetup
}

Run_makesubdir(){
echo "---Making subfolder in the task directory---"
echo "Running: \"makesubdirs $file1 $file2\""
echo "Press enter to continue."
read
makesubdirs $file1 $file2
}

Run_cprunscript(){
echo "---Coping runscripts to the task directory---"
echo "Running: \"cprunscript $sample\""
echo cprunscript $sample
echo "Press enter to continue."
read
cprunscript $sample
}

Run_ruciodownload1(){
echo "---Downloading $file1 sample from Rucio---"
echo "Running: \"ruciodownload $sample $reco_tag1 $scope_tag1 $file1\""
echo "Press enter to continue."
read
ruciodownload $sample $reco_tag1 $scope_tag1 $file1
}

Run_ruciodownload2(){
echo "---Downloading $file2 sample from Rucio---"
echo "Running: \"ruciodownload $sample $reco_tag2 $scope_tag2 $file2\""
echo "Press enter to continue."
read
ruciodownload $sample $reco_tag2 $scope_tag2 $file2
}

Run_mergefiles(){
echo "---Merging files downloaded from Rucio ---"
echo "Running: \"applymerging $file1 $file2\" "
echo "Press enter to continue."
read
applymerging $file1 $file2
}

Run_mergefilessolo(){
echo "---Merging files downloaded from Rucio ---"
echo "Running: \"applymerging $file1\" "
echo "Press enter to continue."
read
applymerging $file1
}


Run_makeplots(){
echo "---Make plots and webdisplay ---"
echo "Running: \"makewebdisplay $file1 $file2\" "
echo "Press enter to continue."
read
makewebdisplay $file1 $file2
#phyvalmake_web_display.py  --outdir=plots $MERGED_TESTFILE --title=$TEST_NAME --logy --normalize --ratio --startpath="BTag" --ratiorange=0.5
}

Run_makeplotssolo(){
echo "---Make plots and webdisplay ---"
echo "Running: \"makewebdisplay $file1 $file2\" "
echo "Press enter to continue."
read
makewebdisplaysolo $file1
}

Run_makeROC(){
echo "---Making ROCcurves---"
echo "Running\"makeROCcurves; makeROCcurves_VRTrack $sample\" "
echo "Press enter to continue."
read
makeROCcurves $sample ; makeROCcurves_VRTrack $sample
}

Run_cptoweb(){
echo "---Copying plots to atlas web---"
echo "Running: \"cptoweb ${run_date} ${task_name}_${sample}\" "
echo "Press enter to continue."
read
cptoweb ${run_date} ${task_name}_${sample}
}

#function run_command( call_command=echo, desc="", run_in_subshell=false ){
##subshell
## $($2 $line)
#
##direct calling of command
#}
