# Prototype steering script for btagging physical validation 

## Set up repo
```
git clone ssh://git@gitlab.cern.ch:7999/ywng/b-tagging-phyval-steering.git
git submodule update --init
git submodule update --init --recursive
``````

## Set up environment 
```
source setup.sh
```
## Example task
Edit the protosteer.sh script. Fill in the correct Rel name/tag/container etc.
```
run_date=Rel22_protosteer

task_name=task1B
sample=Zprime

file1="ref2"
scope_tag1="valid1"
reco_tag1=s3822_r13559_p5061_p5062_p5063

file2="test"
scope_tag2="valid1"
reco_tag2=s3822_r13560_p5061_p5062_p5063
```

```
mkdir task_toy
cp protosteer.sh task_toy
cd task_toy
source protosteer.sh
```
