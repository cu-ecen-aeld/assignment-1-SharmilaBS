#!/bin/bash

writefile=$1
writestr=$2

# Check if both arguments are provided
if [ $# -ne 2 ]
then
    echo "Error: Two arguments required."
    exit 1
fi

# Extract directory path
dirpath=$(dirname "$writefile")

# Create directory if it does not exist
mkdir -p "$dirpath"

# Write string to file
echo "$writestr" > "$writefile"

# Check if file creation succeeded
if [ $? -ne 0 ]
then
    echo "Error: Could not create file."
    exit 1
fi
