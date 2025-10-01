BEGIN { 
  FS = "," 
} 
{ 
  year = 0 
  if (match($0, /[0-9]{4}/)) { 
    year = substr($0, RSTART, RLENGTH) 
  } 
  if (year > 0) { 
    century = int(year / 100) * 100 
    fname = OUTDIR "/Presidents" century ".txt" 
    print $0 >> fname 
    count[fname]++ 
  } 
} 
END { 
  for (f in count) { 
    split(f, arr, "/") 
    print "\tThere are " count[f] " records from " arr[length(arr)] " file" 
  } 
}