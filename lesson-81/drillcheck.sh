#!/bin/bash
# drillcheck.sh - checks the six tasks of the practice drill and prints PASS or FAIL for each (video 81).
# Run it with sudo, on the practice machine only.
# NOTE: task 3 kills the main process of the service crew-beat on purpose, to test that it comes back (Restart=). It waits 3 seconds.
# drillcheck.sh: checks the six tasks of the CloudChai practice drill. Run it with sudo.
[ "$(id -u)" = 0 ] || { echo "Run with sudo."; exit 1; }
pass=0; total=6
ok()  { echo "PASS  task $1: $2"; pass=$((pass+1)); }
bad() { echo "FAIL  task $1: $2"; }

# 1 group crew: ana and ben are in it, cy is not
if getent group crew >/dev/null && id -nG ana 2>/dev/null | grep -qw crew \
   && id -nG ben 2>/dev/null | grep -qw crew && ! id -nG cy 2>/dev/null | grep -qw crew; then
  ok 1 "ana and ben are in crew, cy is not"
else bad 1 "group crew with ana and ben, and not cy"; fi

# 2 folder: group crew, mode 2770, cy may read and enter (ACL)
if [ "$(stat -c %a /srv/crew 2>/dev/null)" = 2770 ] && [ "$(stat -c %G /srv/crew 2>/dev/null)" = crew ] \
   && getfacl -p /srv/crew 2>/dev/null | grep -q '^user:cy:r-x'; then
  ok 2 "/srv/crew is 2770, group crew, cy can read"
else bad 2 "/srv/crew: group crew, mode 2770, ACL r-x for cy"; fi

# 3 service crew-beat runs and comes back after a kill
if systemctl is-active crew-beat >/dev/null 2>&1; then
  old=$(systemctl show -p MainPID --value crew-beat); kill -9 "$old" 2>/dev/null; sleep 3
  new=$(systemctl show -p MainPID --value crew-beat)
  if [ "$new" != 0 ] && [ "$new" != "$old" ]; then ok 3 "crew-beat runs and comes back after a kill"
  else bad 3 "crew-beat did not come back after a kill"; fi
else bad 3 "crew-beat must run, and come back after a kill"; fi

# 4 timer crew-backup.timer is active
if systemctl is-active crew-backup.timer >/dev/null 2>&1; then ok 4 "crew-backup.timer is active"
else bad 4 "crew-backup.timer must be active"; fi

# 5 the archive holds orders.txt
if tar -tzf /var/backups/crew.tar.gz 2>/dev/null | grep -q 'srv/crew/orders.txt'; then
  ok 5 "crew.tar.gz contains orders.txt"
else bad 5 "/var/backups/crew.tar.gz must contain orders.txt"; fi

# 6 ana may restart crew-beat without a password, and nothing else
rules=$(sudo -l -U ana 2>/dev/null | grep -E '^ +\(')
if [ "$(echo "$rules" | grep -c .)" = 1 ] && echo "$rules" | grep -q 'NOPASSWD: /usr/bin/systemctl restart crew-beat$'; then
  ok 6 "ana may restart crew-beat and nothing else"
else bad 6 "ana: sudo, without password, only systemctl restart crew-beat"; fi

echo "$pass of $total pass"
[ "$pass" = "$total" ]
