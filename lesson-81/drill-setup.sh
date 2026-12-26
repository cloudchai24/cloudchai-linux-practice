#!/bin/bash
# drill-setup.sh - prepares the practice machine for the exam drill (video 81): users ana, ben, cy, the acl and sudo tools, /var/backups.
# WARNING: run it as root on a THROWAWAY server or virtual machine only. It creates users and installs packages.
# prepares the practice machine: three users, the acl tool, the backup folder. Run it as root.
for u in ana ben cy; do id $u >/dev/null 2>&1 || useradd -m $u; done
mkdir -p /var/backups
if command -v dnf >/dev/null; then dnf -y -q install acl sudo 2>&1 | tail -1; else DEBIAN_FRONTEND=noninteractive apt-get install -y -qq acl sudo 2>&1 | tail -1; fi
echo setup done
