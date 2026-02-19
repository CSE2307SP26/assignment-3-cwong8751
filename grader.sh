#!/bin/bash

param1=$1
param2=$2

# echo $1
# echo $2

while read line ; do
# clone git repo
git clone --quiet "https://github.com/CSE2307SP26/$line.git" 
cd $line

# checkout  
git checkout --quiet "cipher"
git checkout --quiet $(git rev-list -1 --quiet --before="2026-02-12 10:00:00 -0600" "cipher")

# check file exists 
if [ -f "Cipher.java" ]
then 
	javac Cipher.java
	java Cipher > /dev/null
	
	if [ -f "output.txt" ]
	then 
		if [[ $(diff output.txt ../$1 ) == "" ]]
		then 
			echo "$line: 1"
		else
			echo "$line: 0"
		fi 
	else
		echo "$line: 0"
	fi
else
	echo "$line: 0"
fi	
cd ../
# echo $(pwd)
done

