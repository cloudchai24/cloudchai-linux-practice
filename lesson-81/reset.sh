#!/bin/bash
# reset.sh - puts the practice machine back to "0 of 6" after a drill (video 81). Run it as root, in the folder that holds drillcheck.sh.
# WARNING: THROWAWAY machine only. It removes the services crew-beat and crew-backup, /srv/crew, /var/backups/crew.tar.gz,
# /etc/sudoers.d/crew and the group crew. It keeps the users.
# the reset after a drill: puts the practice machine back to "0 of 6". Run as root.
set -u
echo '$ sudo systemctl disable --now crew-beat crew-backup.timer'; systemctl disable --now crew-beat crew-backup.timer 2>&1 | tail -2
echo '$ sudo rm /etc/systemd/system/crew-beat.service /etc/systemd/system/crew-backup.*'; rm -f /etc/systemd/system/crew-beat.service /etc/systemd/system/crew-backup.*
echo '$ sudo systemctl daemon-reload'; systemctl daemon-reload
echo '$ sudo rm -rf /srv/crew /var/backups/crew.tar.gz /etc/sudoers.d/crew'; rm -rf /srv/crew /var/backups/crew.tar.gz /etc/sudoers.d/crew
echo '$ sudo groupdel crew'; groupdel crew
echo '$ sudo bash drillcheck.sh | tail -n 1'; bash "$(dirname "$0")/drillcheck.sh" | tail -n 1
