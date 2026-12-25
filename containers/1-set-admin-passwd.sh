#! /bin/bash

SECRET_NAME=ADMIN_PASSWD
podman secret exists "${SECRET_NAME}"; code=$(echo $?)
set -euo pipefail

if [ "$code" -eq "0" ]; then
    echo "Existing secret $SECRET_NAME won't be changed - exiting!"
    exit -1

elif [ "$code" -ne "1" ]; then
    echo "'podman secret exists' returned error code $code - exiting!"
    exit $code

fi

while (true); do
    echo ""
    read -s -p "Enter new $SECRET_NAME - at least 12 characters: " first
    if [ "${#first}" -lt "12" ]; then
        echo ""
        echo "Password must be at least 12 characters - exiting!"
        exit -2

    fi

    echo ""
    read -s -p "Again: " second

    if [ "$first" = "$second" ]; then
        echo ""
        echo ""
        echo "Passwords match - saving Podman secret"
        printf "$first" | podman secret create $SECRET_NAME -
        exit 0

    fi

    echo ""
    echo "Passwords don't match - enter them again"

done
