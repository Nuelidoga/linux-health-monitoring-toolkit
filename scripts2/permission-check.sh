#!/bin/bash

REPORT="$HOME/devops-training2/reports/health-report.txt"

echo "" >> "$REPORT"
echo "---- FILE PERMISSIONS ----" >> "$REPORT"

echo "Configuration file:" >> "$REPORT"
ls -l "$HOME/devops-training2/config2/app.config" >> "$REPORT"

echo "" >> "$REPORT"
echo "Monitoring script:" >> "$REPORT"
stat -c "Owner: %U | Group: %G | Permissions: %a" \
"$HOME/devops-training2/scripts2/monitor.sh" >> "$REPORT"

echo "" >> "$REPORT"
echo "Permission check completed."
