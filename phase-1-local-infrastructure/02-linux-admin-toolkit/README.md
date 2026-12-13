# 02 Linux Server Administration Toolkit

**Status:** Complete

## Purpose
Read-only Bash scripts and a systemd timer that report on a Linux server: a system summary, service state, and recent warnings.

## Files
- `server-info.sh`: hostname, uptime, memory and disk.
- `service-check.sh`: state of ssh, cron, systemd-resolved and the Tailscale snap service.
- `log-scan.sh`: warnings from the last hour, grouped by systemd unit.
- `server-info.service` and `server-info.timer`: run `server-info.sh` every 15 minutes.

## Setup
Requires Ubuntu with systemd. Make the scripts executable with `chmod +x`, then install the timer:

```
sudo cp server-info.service server-info.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now server-info.timer
```

The service file runs the script from `/home/ubuntu/hybrid-cloud-devops-portfolio/...`. Change that path if the repo is elsewhere.

## Teardown
```
sudo systemctl disable --now server-info.timer
sudo rm /etc/systemd/system/server-info.service /etc/systemd/system/server-info.timer
sudo systemctl daemon-reload
```

## Notes
`service-check.sh` uses the Tailscale snap service name, `snap.tailscale.tailscaled`. Other installs may use a different name.
