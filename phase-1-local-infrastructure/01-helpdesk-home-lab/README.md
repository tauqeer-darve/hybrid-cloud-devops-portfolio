# 01 Helpdesk Home Lab

**Status:** In progress

## Purpose
Practise basic IT support work on a Linux VM: creating users, checking permissions, confirming SSH access, and reading service status. The project is local and costs nothing.

## Architecture
A Windows 11 laptop runs Multipass. Multipass hosts one Ubuntu 26.04.1 LTS VM named `primary`, with 2 CPUs and 1.9 GiB RAM. Tailscale runs inside the VM for private access from my own devices. No AWS resources are used.

## Prerequisites
- Windows with Multipass 1.17.2 or later
- A Tailscale account
- A GitHub account with this repo cloned into the VM

## Setup steps
1. Create the VM: `multipass launch --name primary` (the VM is already created for this project).
2. Open a shell: `multipass shell primary`.
3. Install and start Tailscale in the VM, then confirm the connection with `tailscale status`.
4. Clone the repo: `git clone https://github.com/tauqeer-darve/hybrid-cloud-devops-portfolio.git`.

## Checks performed
- Created a standard user with `sudo adduser --disabled-password --gecos "" helpdesk_test`, confirmed it was not in `sudo`, and confirmed it could not read `/home/ubuntu`.
- Confirmed `ssh.service` is active and enabled, with password login disabled and root login restricted to keys.

## Deployment
None. This project is a local lab.

## Teardown
1. Remove any test users: `sudo deluser --remove-home <username>`.
2. Stop the VM when finished: `multipass stop primary`. Delete it only when you no longer need it: `multipass delete primary` then `multipass purge`.

## $0.00 idle lifecycle
Nothing runs in AWS, so idle AWS cost is $0.00. The VM uses local disk and memory only.

## Troubleshooting
See [docs/issues-log.md](../../docs/issues-log.md). Logged so far: the personal email in commit `e8c9e80`.

## What I would change next
- Add a proper Helpdesk-style user and permissions exercise with a written checklist.
- Confirm the `agetty` log messages with a short check before deciding whether to ignore them.
- Add screenshots of the checks to `screenshots/`, after removing any IP addresses.
