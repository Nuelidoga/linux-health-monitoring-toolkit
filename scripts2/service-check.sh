#!/bin/bash

REPORT="$HOME/devops-training2/reports/health-report.txt"

echo "" >> "$REPORT"
echo "---- SERVICE STATUS ----" >> "$REPORT"

SERVICE="cron"

STATUS=$(systemctl is-active "$SERVICE")

echo "Service: $SERVICE" >> "$REPORT"
echo "Status: $STATUS" >> "$REPORT"

if [ "$STATUS" = "active" ]; then
    echo "OK: $SERVICE is running." >> "$REPORT"
else
    echo "WARNING: $SERVICE is not running." >> "$REPORT"
fi

echo "Service check completed."
