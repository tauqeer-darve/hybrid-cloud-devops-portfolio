#!/bin/bash
# server-info.sh: prints a short summary of this server. Read-only.

# Network name of this machine (the "who am I" of the server).
echo "Hostname: $(hostname)"
# How long the system has been running, in human-readable form (e.g. "up 3 days, 2 hours").
echo "Uptime: $(uptime -p)"
# Memory usage; -h shows sizes in human-readable units (MiB/GiB) instead of bytes.
echo "Memory:"
free -h
# Free space on the root filesystem only; -h keeps the sizes human-readable.
echo "Disk (/):"
df -h /
