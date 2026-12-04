#!/bin/bash
# Author: Amit Raturi
echo "===== Amit Raturi | 2601201026 | $(date) ====="
echo "CPU: $(lscpu | awk -F: '/Model name/ {gsub(/^ +/,"",$2); print $2}')"
echo "Cores: $(nproc)"
free -h | awk '/Mem:/ {print "Memory total: "$2", used: "$3}'
echo "Top 3 processes by CPU:"
ps aux --sort=-%cpu | head -4 | awk 'NR>1 {print $3"%  "$11}'
echo "Report generated successfully."
