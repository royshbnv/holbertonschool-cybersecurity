#!/bin/bash
grep -F "$2" "$1" | grep -oP 'cmd=\K[A-Za-z0-9+/=]+' | head -n 1 | base64 -d > "$3"
