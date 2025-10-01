#!/usr/bin/env bash 
# hw3.sh ? 
 
set -euo pipefail 
 
# Task 1: Parse parameters using getopts 
sedsrc="" 
awksrc="" 
datafile="" 
 
OPTIND=1 
while getopts ":s:a:f:" opt; do 
  case "$opt" in 
    s) sedsrc="$OPTARG" ;; 
    a) awksrc="$OPTARG" ;; 
    f) datafile="$OPTARG" ;; 
    \?) 
      echo "Invalid Option: -$OPTARG" 
      exit 1 
      ;; 
    :) 
      echo "Error: -$OPTARG requires an argument." 
      echo "Usage: ./hw3.sh [-s sedsrc] [-a awksrc] [-f inputFile]" 
      exit 1 
      ;; 
  esac 
done 
 
if [[ $# -eq 0 ]]; then 
  echo "Missing required parameters" 
  echo "Usage: ./hw3.sh [-s sedsrc] [-a awksrc] [-f inputFile]" 
  exit 1 
fi 
 
if [[ -z "$sedsrc" || -z "$awksrc" || -z "$datafile" ]]; then 
  echo "Missing required parameters" 
  echo "Usage: ./hw3.sh [-s sedsrc] [-a awksrc] [-f inputFile]" 
  exit 1 
fi 
 
# Task 2: Create folder structure and download presidents.csv 
GetFile() { 
  echo "Task 2: Checking for data structure" 
  MONTH=$(date +%m) 
  DIR="presidentData/$MONTH" 
  if [[ ! -d "$DIR" ]]; then 
    echo "	Customer folder [$DIR] is missing" 
    echo "	Creating folder" 
    mkdir -p "$DIR" 
  else 
    echo "	Customer folder [$DIR] exists" 
  fi 
  echo "	Retreving $datafile from icarus Web server" 
  wget -q -O "$DIR/$datafile" https://icarus.cs.weber.edu/~dweidman/CS3030/presidents.csv > log 2>&1 
  echo "	Got it" 
} 
 
# Task 3: Run sed script to update date formats 
UpdateFile() { 
  echo "Task 3: Updating date format" 
  MONTH=$(date +%m) 
  DIR="presidentData/$MONTH" 
  sed -i.bak -f "$sedsrc" "$DIR/$datafile" 
} 
 
# Task 4: Run awk script to split by century 
SplitFile() { 
  echo "Task 4: Spliting file based on century" 
  MONTH=$(date +%m) 
  DIR="presidentData/$MONTH" 
  awk -v OUTDIR="$DIR" -f "$awksrc" "$DIR/$datafile" 
} 
 
GetFile 
UpdateFile 
SplitFile 
 
echo "Bye" 
 