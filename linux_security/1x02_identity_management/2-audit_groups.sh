#!/bin/bash
awk -F: '$3 >= 1000 {print $1}' /etc/passwd | while read -r user; do
    for g in $(id -nG "$user" 2>/dev/null); do
        echo "$g" | grep -Eq '^(disk|docker|shadow)$' && echo "$user:$g"
    done
done
