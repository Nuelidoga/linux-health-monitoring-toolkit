#!/bin/bash

# Linux System Information Report

REPORT="$HOME/devops-training2/reports/system-report.txt"

echo "====================================" > "$REPORT"
echo "       LINUX SYSTEM INFORMATION" >> "$REPORT"
echo "====================================" >> "$REPORT"

echo "Date: $(date)" >> "$REPORT"
echo "Hostname: $(hostname)" >> "$REPORT"
echo "Current User: $(whoami)" >> "$REPORT"
echo "User ID and Groups: $(id)" >> "$REPORT"
echo "Operating System:" >> "$REPORT"
cat /etc/os-release >> "$REPORT"
echo "Kernel Version: $(uname -r)" >> "$REPORT"

echo "====================================" >> "$REPORT"

echo "System information report generated."


