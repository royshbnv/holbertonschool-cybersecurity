#!/bin/bash
ls -l "$1" | awk '$1 !~ /^d/ && $5 > 1024 {print $NF}'
