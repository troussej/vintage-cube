#!/bin/bash

#diff between two versions of the cube
# checkout the two versions you want to compare then save the diff to a temp file
v1=$1
v2=$2
diff_file=$(mktemp)

mkdir -p out

git diff $v1 $v2 -- cube.csv > $diff_file

# extract lines starting with plus as "in.txt" and lines starting with minus as "out.txt"
grep '^+' $diff_file > out/in.txt
grep '^-' $diff_file > out/out.txt  
echo "Diff saved to $diff_file"

# rm $diff_file