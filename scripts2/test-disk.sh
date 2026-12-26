#!/bin/bash

DISK_PERCENT=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Disk usage: ${DISK_PERCENT}%"

if [ "$DISK_PERCENT" -ge 80 ]; then
    echo "WARNING: Disk usage is high."
else
    echo "OK: Disk usage is healthy."
fi
