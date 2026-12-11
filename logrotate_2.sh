#!/bin/bash

df -h
echo
logrotate -v /etc/logrotate.conf
echo
find /var/log -type f -name "*.log.*" -mtime +7 -delete -print
echo
df -h
echo
free -h
