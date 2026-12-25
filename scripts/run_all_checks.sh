#!/bin/bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$PROJECT_DIR"

echo "===== HEALTH REPORT ====="
./scripts/health_check.sh

echo
echo "===== RESOURCE ALERTS ====="
./scripts/alert.sh

echo
echo "===== SERVICE MONITORING ====="
./scripts/service_monitor.sh

echo
echo "===== MONITORING COMPLETED ====="
