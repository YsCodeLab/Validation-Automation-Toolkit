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
Edit the protosteer.sh script. Fill in the correct Rel name/tag/container etc
```
mkdir task_toy
cp protosteer.sh task_toy
source protosteer
```
