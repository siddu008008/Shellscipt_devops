#!/bin/bash

read -r -p "Enter the directory path: " dir
if [ -d $dir ]; then
	echo "Folder exist"
else
	mkdir -p "$dir"
	echo "Folder created successfully"
fi
