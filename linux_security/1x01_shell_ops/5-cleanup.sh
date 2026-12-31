#!/bin/bash
for user in $(cat "$1"); do
    if id "$user" >/dev/null 2>&1; then
        usermod -L "$user"
        echo "User $user locked"
    else
        echo "User $user not found"
    fi
done
