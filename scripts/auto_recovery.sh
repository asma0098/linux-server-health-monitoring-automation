#!/bin/bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

RECOVERY_LOG="$PROJECT_DIR/logs/recovery.log"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

SERVICE="nginx"

if [[ "${1:-}" != "--execute" ]]
then
    echo "DRY RUN MODE"
    echo "Configured recovery service: $SERVICE"
    echo "To attempt recovery, run: sudo $0 --execute"
    exit 0
fi

if systemctl is-active --quiet "$SERVICE"
then

    echo "[$DATE] Service $SERVICE is active. Restarting..." | tee -a "$RECOVERY_LOG"

    if systemctl restart "$SERVICE" && systemctl is-active --quiet "$SERVICE"
    then
        echo "[$DATE] RECOVERY SUCCESS: $SERVICE" | tee -a "$RECOVERY_LOG"
    else
        echo "[$DATE] RECOVERY FAILED: $SERVICE" | tee -a "$RECOVERY_LOG"
    fi

else

    echo "[$DATE] Service $SERVICE is inactive. Attempting start..." | tee -a "$RECOVERY_LOG"

    if systemctl start "$SERVICE" && systemctl is-active --quiet "$SERVICE"
    then
        echo "[$DATE] RECOVERY SUCCESS: $SERVICE" | tee -a "$RECOVERY_LOG"
    else
        echo "[$DATE] RECOVERY FAILED: $SERVICE" | tee -a "$RECOVERY_LOG"
    fi

fi
