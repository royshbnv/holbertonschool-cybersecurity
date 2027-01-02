#!/bin/bash
grep -F "$2" "$1" | awk -F'[][]' '{split($1,a," "); print $2 "," a[1]}' | sort -t',' -k2,2 > "$3"
