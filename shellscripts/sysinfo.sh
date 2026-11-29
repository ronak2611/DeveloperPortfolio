#!/bin/bash
# Author: Ronak, Roll No: 2601730450

echo "=============================================="
echo " System Report"
echo " Name: Ronak  Roll No: 2601730450"
echo " Date: $(date)"
echo "=============================================="

echo ""
echo "--- CPU ---"
lscpu | grep -E "Model name|^CPU\(s\)"

echo ""
echo "--- Memory ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "  Used: " $3}'

echo ""
echo "--- Top 3 Processes by CPU ---"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
