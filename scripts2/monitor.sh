
#!/bin/bash

REPORT="$HOME/devops-training2/reports/health-report.txt"

echo "====================================" > "$REPORT"
echo "       LINUX RESOURCE REPORT" >> "$REPORT"
echo "====================================" >> "$REPORT"

echo "Report Date: $(date)" >> "$REPORT"

echo "" >> "$REPORT"
echo "---- MEMORY USAGE ----" >> "$REPORT"
free -h >> "$REPORT"

TOTAL_MEM=$(free -b | awk '/Mem:/ {print $2}')
AVAILABLE_MEM=$(free -b | awk '/Mem:/ {print $7}')
MEM_PERCENT=$((AVAILABLE_MEM * 100 / TOTAL_MEM))

echo "Available memory: ${MEM_PERCENT}%" >> "$REPORT"

if [ "$MEM_PERCENT" -lt 20 ]; then
    echo "WARNING: Low available memory." >> "$REPORT"
else
    echo "OK: Memory availability is healthy." >> "$REPORT"
fi

echo "" >> "$REPORT"
echo "---- DISK USAGE ----" >> "$REPORT"
df -h / >> "$REPORT"

DISK_PERCENT=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

if [ "$DISK_PERCENT" -ge 80 ]; then
    echo "WARNING: Disk usage is high: ${DISK_PERCENT}%." >> "$REPORT"
else
    echo "OK: Disk usage is healthy: ${DISK_PERCENT}%." >> "$REPORT"
fi

echo "" >> "$REPORT"
echo "---- TOP PROCESSES ----" >> "$REPORT"
ps aux --sort=-%cpu | head -6 >> "$REPORT"

echo "" >> "$REPORT"
echo "---- PROJECT DIRECTORY SIZE ----" >> "$REPORT"
du -sh "$HOME/devops-training2" >> "$REPORT"

echo "====================================" >> "$REPORT"
echo "Resource monitoring completed."
