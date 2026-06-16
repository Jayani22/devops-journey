#!/bin/bash

echo "==============================="
echo "SERVER HEALTH REPORT"
echo "==============================="

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
MEM_USAGE=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 * 100}')
CPU_LOAD=$(uptime | awk -F'load average:' '{print $2}' | cut -d',' -f1)
CPU_LOAD_INT=$(echo "$CPU_LOAD" | cut -d'.' -f1)
OVERALL_STATUS="HEALTHY"

echo ""
echo "Disk Used: ${DISK_USAGE}%"
if [ "$DISK_USAGE" -lt 80 ]; then
	echo "Disk Status: PASS"
else
	echo "Disk Status: FAIL"
	OVERALL_STATUS="CRITICAL"
fi

echo ""
echo "Memory Used: ${MEM_USAGE}%"
if [ "$MEM_USAGE" -lt 80 ]; then
	echo "Memory Status: PASS"
else
	echo "Memory Staus: FAIL"
	OVERALL_STATUS="CRITICAL"
fi

echo ""
echo "CPU Load: $CPU_LOAD"
if [ "$CPU_LOAD_INT" -lt 2 ]; then
	echo "CPU Status: PASS"
else
	echo "CPU Status: FAIL"
	OVERALL_STATUS="CRITICAL"
fi

echo ""
echo "Date and Time"
date

echo ""
echo "Hostname:"
hostname

echo ""
echo "Disk Usage:"
df -h /

echo ""
echo "Memory Usage:"
free -h | grep Mem

echo ""
echo "CPU Load:"
uptime | awk -F'load average:' '{print $2}'

echo ""
echo "==========================="
echo "OVERALL STATUS: $OVERALL_STATUS"
echo "==========================="
