#! /bin/bash

set -euo pipefail
source ./set-envars.sh

echo ""
echo "Getting administrator password"

while (true); do
    echo ""
    read -s -p "Enter new ${PASSWD_ID} - at least 12 characters: " first
    if [ "${#first}" -lt "12" ]; then
        echo ""
        echo "Password must be at least 12 characters - exiting!"
        exit 255

    fi

    echo ""
    read -s -p "Again: " second

    if [ "$first" = "$second" ]; then
        echo ""
        echo ""
        echo "Passwords match - saving Podman secret"
        echo "$first" > ${PASSWD_FILE}
        chmod go-rwx ${PASSWD_FILE}
        break

    fi

    echo ""
    echo "Passwords don't match - enter them again"

done
