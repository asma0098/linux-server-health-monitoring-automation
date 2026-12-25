#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPORT_DIR="$PROJECT_DIR/reports"

mkdir -p "$REPORT_DIR"

DATE=$(date '+%Y-%m-%d_%H-%M-%S')
REPORT="$REPORT_DIR/health_report_$DATE.txt"

{
    echo "======================================"
    echo "      LINUX SERVER HEALTH REPORT"
    echo "======================================"

    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo "OS: $(. /etc/os-release && echo "$PRETTY_NAME")"
    echo "Uptime: $(uptime -p)"

    echo
    echo "----- CPU / LOAD -----"
    uptime

    echo
    echo "----- MEMORY -----"
    free -h

    echo
    echo "----- DISK -----"
    df -h

    echo
    echo "----- TOP CPU PROCESSES -----"
    ps aux --sort=-%cpu | head -n 6

    echo
    echo "----- TOP MEMORY PROCESSES -----"
    ps aux --sort=-%mem | head -n 6

} | tee "$REPORT"

echo
echo "Report saved to: $REPORT"
