#!/bin/bash

TOTAL_MEM=$(free -b | awk '/Mem:/ {print $2}')
AVAILABLE_MEM=$(free -b | awk '/Mem:/ {print $7}')

MEM_PERCENT=$((AVAILABLE_MEM * 100 / TOTAL_MEM))

echo "Available memory: ${MEM_PERCENT}%"

if [ "$MEM_PERCENT" -lt 20 ]; then
    echo "WARNING: Low available memory."
else
    echo "OK: Memory availability is healthy."
fi
