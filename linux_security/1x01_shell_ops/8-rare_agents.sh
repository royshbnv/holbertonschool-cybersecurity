#!/bin/bash
awk -F'"' 'NF >= 7 {print $6}' "$1" | sort | uniq -c | awk '$1 < 10 {sub(/^[[:space:]]*[0-9]+[[:space:]]/, ""); print}'
