#!/bin/bash
# service-check.sh: reports whether key services are running. Read-only.

# Loop over each service name that matters on this box: remote shell (ssh),
# scheduled jobs (cron), DNS resolution (systemd-resolved), and remote access/VPN
# (tailscaled, installed here as the snap unit snap.tailscale.tailscaled).
for service in ssh cron systemd-resolved snap.tailscale.tailscaled; do
	# Ask systemd for the service's current state (e.g. "active", "inactive", "failed")
	state=$(systemctl is-active "$service")
	# Print the result as "<service>: <state>" for a quick, scannable overview.
	echo "$service: $state"
done
