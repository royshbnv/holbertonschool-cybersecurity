#!/bin/bash
ls -l "$1" | awk '{print $3}' | grep -v '^$' | sort | uniq -c | sort -nr | head -1
