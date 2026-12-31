#!/bin/bash
printf '%s\n' '#!/bin/bash' 'cat /var/www/html/secret_config.php' > /usr/local/bin/audit-read-secret && chown root:root /usr/local/bin/audit-read-secret && chmod 755 /usr/local/bin/audit-read-secret && printf '%s ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret ""\n' "$1" > /etc/sudoers.d/audit-gateway && chmod 440 /etc/sudoers.d/audit-gateway
