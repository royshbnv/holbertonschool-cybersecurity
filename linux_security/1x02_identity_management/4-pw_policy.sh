#!/bin/bash
dpkg -s "${1:-libpam-pwquality}" >/dev/null 2>&1 || { apt-get update && apt-get install -y ${1}; }
line="password requisite pam_pwquality.so minlen=12 minclass=3"
grep -q "pam_pwquality.so" "${2:-/etc/pam.d/common-password}" && sed -i "s/.*pam_pwquality\.so.*/$line/" "${2:-/etc/pam.d/common-password}" || echo "$line" >> "${2:-/etc/pam.d/common-password}"
