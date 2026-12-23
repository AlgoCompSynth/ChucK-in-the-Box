#!/bin/bash
set -e

if [ -f /run/secrets/admin_password ]; then
  echo "$USERNAME:$(cat /run/secrets/admin_password)" | chpasswd
fi

exec "$@"
