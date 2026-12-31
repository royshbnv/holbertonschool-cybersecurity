#!/bin/bash
set -e

[[ "$1" =~ ^[a-z_][a-z0-9_-]*$ ]] || exit 1
id "$1" >/dev/null

printf '%s\n' '#!/bin/bash' '[ "$#" -eq 0 ] || exit 1' '/bin/cat /var/www/html/secret_config.php' > /usr/local/bin/audit-read-secret

chown root:root /usr/local/bin/audit-read-secret
chmod 755 /usr/local/bin/audit-read-secret

printf '%s ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret\n' "$1" > /etc/sudoers.d/audit-gateway

chown root:root /etc/sudoers.d/audit-gateway
chmod 440 /etc/sudoers.d/audit-gateway
