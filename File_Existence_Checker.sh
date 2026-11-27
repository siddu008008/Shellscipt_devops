#!/bin/bash

read -p "Enter the filename: " filename

if [ -f $filename ]; then
	echo "File exist"
	echo "File Size:"
	du -h "$filename"
	echo "File permissions:"
	ls -l "$filename"
else
	echo "File Not found"
fi
