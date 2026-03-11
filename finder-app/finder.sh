#!/bin/bash

filesdir=$1
searchstr=$2

# Check if parameters are provided
if [ $# -ne 2 ]
then
    echo "Error: Two arguments required."
    exit 1
fi

# Check if directory exists
if [ ! -d "$filesdir" ]
then
    echo "Error: Directory does not exist."
    exit 1
fi

# Count number of files
file_count=$(find "$filesdir" -type f | wc -l)

# Count matching lines
match_count=$(grep -r "$searchstr" "$filesdir" | wc -l)

# Print result
echo "The number of files are $file_count and the number of matching lines are $match_count"
