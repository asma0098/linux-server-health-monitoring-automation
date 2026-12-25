#!/bin/bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source "$PROJECT_DIR/config/thresholds.conf"

DATE=$(date '+%Y-%m-%d %H:%M:%S')

ALERT_LOG="$PROJECT_DIR/logs/alerts.log"

LOAD=$(awk '{print $1}' /proc/loadavg)

MEMORY=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')

DISK=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

check_threshold() {

    metric="$1"
    value="$2"
    threshold="$3"

    if awk -v v="$value" -v t="$threshold" 'BEGIN {exit !(v >= t)}'
    then
        echo "[$DATE] WARNING $metric=$value threshold=$threshold" | tee -a "$ALERT_LOG"
    else
        echo "[$DATE] OK $metric=$value threshold=$threshold"
    fi
}

check_threshold "CPU_LOAD" "$LOAD" "$CPU_LOAD_WARNING"

check_threshold "MEMORY_PERCENT" "$MEMORY" "$MEMORY_WARNING_PERCENT"

check_threshold "DISK_PERCENT" "$DISK" "$DISK_WARNING_PERCENT"
