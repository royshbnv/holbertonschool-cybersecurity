#!/bin/bash
sed -i '/^PermitRootLogin/d; /^PasswordAuthentication/d; /^PubkeyAuthentication/d' "$1"
sed -i '1i PermitRootLogin no\nPasswordAuthentication no\nPubkeyAuthentication yes' "$1"
sshd -t -f "$1" && systemctl reload ssh
