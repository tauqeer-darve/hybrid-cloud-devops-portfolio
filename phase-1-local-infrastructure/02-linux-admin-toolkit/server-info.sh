#!/bin/bash
# server-info.sh: prints a short summary of this server. Read-only.

echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"
echo "Memory:"
free -h
echo "Disk (/):"
df -h /

