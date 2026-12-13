# 01 Helpdesk Home Lab

**Status:** Complete

## Purpose
A local Linux VM for practising basic IT support: networking checks, services and logs, user lockouts, a failing service, and shared folder permissions. Nothing runs in AWS, so idle cost is $0.00.

## Setup
1. Install Multipass on Windows.
2. Create the VM: `multipass launch 26.04 --name primary --cpus 2 --memory 2G --disk 10G`
3. Open a shell: `multipass shell primary`
4. Install Tailscale in the VM and confirm it with `tailscale status`.
5. Clone the repo: `git clone https://github.com/tauqeer-darve/hybrid-cloud-devops-portfolio.git`

## Scenarios
- **Networking:** Check the interfaces with `ip -br addr` and DNS with `getent hosts github.com`.
- **Services and logs:** Stop, start and check `cron` with `systemctl`, then read its log with `journalctl -u cron`.
- **Locked user:** Create a test user, lock it with `passwd -l`, confirm `su` refuses the password, then unlock it with `passwd -u`.
- **Failing service:** Create a small systemd service. Fix the `ExecStart` path so it matches the script's filename, then reload and start it.
- **Shared folder:** Create a group and a folder with setgid (`chmod 2775`). Confirm a group member can write, then confirm that `755` blocks the write.

## Teardown
Remove test users with `sudo deluser --remove-home <user>`. Stop the VM with `multipass stop primary`, or remove it with `multipass delete primary` followed by `multipass purge`.

## Troubleshooting
Test problems are recorded in the daily logs under `docs/daily-notes/`.
