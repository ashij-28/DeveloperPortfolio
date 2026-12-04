#!/bin/bash
# Author: Aashi Jain (Roll No: 2601420011)
# Description: Prints a formatted system information report.
# Usage: ./ShellScripts/sysinfo.sh

NAME="Aashi Jain"
ROLL="2601420011"

echo "=============================================="
echo " Name: $NAME | Roll No: $ROLL | Date: $(date)"
echo "=============================================="

echo ""
echo "--- CPU ---"
if command -v lscpu >/dev/null 2>&1; then
    CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
else
    CPU_MODEL=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)
fi
CPU_CORES=$(grep -c '^processor' /proc/cpuinfo)
echo "Model : ${CPU_MODEL:-Unknown}"
echo "Cores : $CPU_CORES"

echo ""
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total : " $2; print "Used  : " $3}'

echo ""
echo "--- Top 3 Processes by CPU ---"
printf "%-10s %-8s %-6s %s\n" "USER" "PID" "%CPU" "COMMAND"
ps aux | tail -n +2 | sort -nrk 3 | head -3 | awk '{printf "%-10s %-8s %-6s %s\n", $1, $2, $3, $11}'

echo ""
echo "=============================================="
echo " Report generated successfully."
echo "=============================================="
