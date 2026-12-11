#!/bin/bash

echo "== $(hostname) | $(uptime -p) =="
echo "                     "
echo "Load: $(cut -d' ' -f1-3 /proc/loadavg) ($(nproc) cores)"
echo "                     "
echo " $(free -h)"
echo "                     "
echo "$(df -hT)"
echo "                     "
echo "$(systemctl list-units --type=service --state=running --no-pager) | $(systemctl list-units --type=servi>
echo "                     "
echo "$(ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6)"
