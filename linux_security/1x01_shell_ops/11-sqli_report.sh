#!/bin/bash
grep -i "$2" "$1" | awk '{print $4" "$5","$1}' | sed 's/\[//g; s/\]//g' | sort -t',' -k2,2 > "$3"
