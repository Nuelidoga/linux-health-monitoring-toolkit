#!/bin/bash

REPORT="$HOME/devops-training2/reports/health-report.txt"

echo "" >> "$REPORT"
echo "---- CPU USAGE ----" >> "$REPORT"

CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d',' -f1)

CPU_USAGE=$(awk -v idle="$CPU_IDLE" 'BEGIN {printf "%.1f", 100-idle}')

echo "CPU Usage: ${CPU_USAGE}%" >> "$REPORT"

if awk -v cpu="$CPU_USAGE" 'BEGIN {exit !(cpu >= 80)}'; then
    echo "WARNING: CPU usage is high." >> "$REPORT"
else
    echo "OK: CPU usage is healthy." >> "$REPORT"
fi

echo "CPU monitoring completed."
