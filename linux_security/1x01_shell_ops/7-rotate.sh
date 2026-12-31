#!/bin/bash
mkdir -p "$1/backups"
find "$1" -maxdepth 1 -name "*.log" -size +1k -exec gzip {} \; -exec mv {}.gz "$1/backups/" \;
find "$1" -maxdepth 1 -name "*.log" -size -1k -exec basename {} \; | sed 's/^/Skipping small file: /'
