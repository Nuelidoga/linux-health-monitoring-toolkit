#!/bin/bash

PROJECT="$HOME/devops-training2"
REPORT="$PROJECT/reports/health-report.txt"

START_TIME=$(date)

echo "========================================" > "$REPORT"
echo "       LINUX SERVER HEALTH REPORT" >> "$REPORT"
echo "========================================" >> "$REPORT"

echo "Started: $START_TIME" >> "$REPORT"
echo "" >> "$REPORT"

run_check() {
    NAME="$1"
    SCRIPT="$2"

    echo "Running: $NAME"

    if bash "$PROJECT/scripts2/$SCRIPT"; then
        echo "SUCCESS: $NAME completed."
    else
        echo "FAILED: $NAME encountered an error."
    fi
}

run_check "System information" "system-info.sh"
run_check "Resource monitoring" "monitor.sh"
run_check "CPU monitoring" "cpu-check.sh"
run_check "Service monitoring" "service-check.sh"
run_check "Permission monitoring" "permission-check.sh"

echo "" >> "$REPORT"
echo "========================================" >> "$REPORT"
echo "Completed: $(date)" >> "$REPORT"
echo "All monitoring tasks have been executed." >> "$REPORT"

echo "========================================"
echo "Linux health check completed."
echo "Report: $REPORT"

