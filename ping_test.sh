#!/bin/bash

while read -r i
do
echo "Checking reachability of" "$i"
ping -c 4 -w 5 $i > /dev/null 2>&1
	if [ $? -eq 0 ] 
	then
	echo $i "-> success" >> logs.txt
	else
	echo $i "-> failed" >> logs.txt
	fi
done < file.txt

