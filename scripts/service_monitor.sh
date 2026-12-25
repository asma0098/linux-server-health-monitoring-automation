#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

SERVICE_FILE="$PROJECT_DIR/config/services.conf"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

while IFS= read -r service || [[ -n "$service" ]]
do

    [[ -z "$service" || "$service" == \#* ]] && continue

    if systemctl is-active --quiet "$service"
    then
        echo "[$DATE] OK service=$service state=active"
    else
        echo "[$DATE] WARNING service=$service state=inactive"
    fi

done < "$SERVICE_FILE"
