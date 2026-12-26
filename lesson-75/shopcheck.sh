#!/bin/bash
# CloudChai capstone check, shared by videos 75 to 79. Same file in every capstone lesson folder.
# Used by video 75. Run it on your capstone server shop01 to see which of the 20 requirements pass.
# It only reads your system (its one temporary test folder is removed again). Needs sudo.
# shopcheck.sh: checks the 20 requirements of the CloudChai capstone server "shop01".
# Run as root: sudo bash shopcheck.sh      (it only reads; its one temporary folder is removed again)
# Works on Rocky Linux 10 and Ubuntu 26.04. Needs: sudo, curl, getent, findmnt.
[ "$(id -u)" = 0 ] || { echo "Run with sudo."; exit 1; }
cd / || exit 1   # the test users must be able to enter the current folder
SHOP=${SHOP:-/srv/shop}; FSTAB=${FSTAB:-/etc/fstab}   # the defaults are right for the capstone
pass=0; fail=0; skip=0
. /etc/os-release
case "$ID" in ubuntu|debian) FAM=deb ;; *) FAM=rpm ;; esac
ok()   { printf 'PASS  R%-2s %s\n' "$1" "$2"; pass=$((pass+1)); }
no()   { printf 'FAIL  R%-2s %s\n' "$1" "$2"; fail=$((fail+1)); }
skp()  { printf 'SKIP  R%-2s %s\n' "$1" "$2"; skip=$((skip+1)); }
chk()  { n=$1; t=$2; shift 2; if "$@" >/dev/null 2>&1; then ok "$n" "$t"; else no "$n" "$t"; fi; }

# --- Part 1: server, users, permissions
chk 1  "hostname is shop01" test "$(hostnamectl --static 2>/dev/null)" = shop01
r2() { for u in lena raj tom; do id "$u" || return 1; done; id -nG lena | grep -qw shop && id -nG raj | grep -qw shop && ! id -nG tom | grep -qw shop; }
chk 2  "lena, raj, tom exist; lena and raj are in group shop" r2
chk 3  "/srv/shop is group shop, mode 2770" test "$(stat -c '%G %a' "$SHOP" 2>/dev/null)" = "shop 2770"
# a real read and a real write attempt: "test -r" of uutils (Ubuntu) ignores ACLs
r4() { f=$SHOP/www/index.html; runuser -u raj -- sh -c ": >> $f" && runuser -u tom -- cat "$f" >/dev/null && ! runuser -u tom -- sh -c ": >> $f"; }
chk 4  "raj can write the page, tom can only read it" r4
r5() { o=$(sudo -l -U raj 2>/dev/null); echo "$o" | grep -q '/usr/bin/systemctl restart nginx' && [ "$(echo "$o" | grep -c 'systemctl')" = 1 ] && ! echo "$o" | grep -Eq '\(ALL[^)]*\) +(NOPASSWD: *)?ALL'; }
chk 5  "raj may only run: systemctl restart nginx" r5
r6() { for u in lena raj tom; do chage -l "$u" | grep -q 'Maximum.*: 90$' || return 1; done; }
chk 6  "passwords of lena, raj and tom expire after 90 days" r6

# --- Part 2: storage, network, services
r7() { [ "$(findmnt -no FSTYPE "$SHOP")" = xfs ] && findmnt -no SOURCE "$SHOP" | grep -q 'shopvg-data'; }
chk 7  "/srv/shop is an XFS volume from LVM (shopvg/data)" r7
r8() { grep -Eq "^[^#]*[[:space:]]$SHOP[[:space:]]" "$FSTAB" && findmnt --verify --tab-file "$FSTAB"; }
chk 8  "the mount is in /etc/fstab and findmnt --verify finds no errors" r8
chk 9  "shop.lab resolves" getent hosts shop.lab
r10() { systemctl is-enabled --quiet nginx && [ "$(curl -s -o /dev/null -m 3 -w '%{http_code}' http://shop.lab:8080/)" = 200 ]; }
chk 10 "nginx is enabled and the page answers 200 on port 8080" r10
chk 11 "nginx restarts by itself (Restart=always)" test "$(systemctl show nginx -p Restart --value)" = always
r12() { m=$(systemctl show nginx -p MemoryMax --value); [ "$m" != infinity ] && [ -n "$m" ]; }
chk 12 "nginx has a memory limit (MemoryMax)" r12

# --- Part 3: security
r13() { o=$(sshd -T 2>/dev/null); echo "$o" | grep -qx 'permitrootlogin no' && echo "$o" | grep -qx 'passwordauthentication no' && echo "$o" | grep -qx 'allowgroups shop'; }
chk 13 "ssh: no root login, no passwords, only group shop" r13
if [ $FAM = rpm ]; then
  r14() { s=$(firewall-cmd --list-services); p=$(firewall-cmd --list-ports); [ "$s" = ssh ] && [ "$p" = 8080/tcp ]; }
else
  r14() { o=$(ufw status); echo "$o" | grep -q '^Status: active' && echo "$o" | grep -q '^22/tcp.*ALLOW' && echo "$o" | grep -q '^8080/tcp.*ALLOW'; }
fi
chk 14 "firewall allows only ssh and 8080" r14
if [ $FAM = rpm ]; then
  r15() { [ "$(getenforce)" = Enforcing ] && ls -Z "$SHOP/www/index.html" | grep -q httpd_sys_content_t; }
  chk 15 "SELinux is enforcing and the page has the web label" r15
else skp 15 "SELinux (Rocky only)"; fi
if [ $FAM = rpm ]; then
  r16() { systemctl is-enabled --quiet dnf-automatic.timer && grep -Eq '^apply_updates *= *yes' /etc/dnf/automatic.conf; }
else
  r16() { grep -Eq 'Unattended-Upgrade.*"1"' /etc/apt/apt.conf.d/20auto-upgrades; }
fi
chk 16 "automatic security updates are on" r16

# --- Part 4: backup, restore, monitoring
chk 17 "a timer makes the nightly backup" systemctl is-enabled --quiet shop-backup.timer
r18() { a=$(ls -1t /var/backups/shop/shop-*.tar.gz 2>/dev/null | head -n 1); [ -n "$a" ] || return 1; d=$(mktemp -d) || return 1; tar -xzf "$a" -C "$d" && diff -r "$d/shop" "$SHOP"; r=$?; rm -rf "$d"; return $r; }
chk 18 "the newest backup restores and matches /srv/shop" r18
r19() { u=$(df --output=pcent "$SHOP" | tail -n 1 | tr -dc 0-9); [ "$u" -lt 80 ] && systemctl is-enabled --quiet shop-disk.timer; }
chk 19 "/srv/shop is below 80 percent and a timer watches it" r19
r20() { [ "$(systemctl --failed --no-legend | wc -l)" = 0 ]; }
chk 20 "no failed units" r20

total=$((pass+fail))
echo "$pass of $total pass ($skip skipped)"
[ "$fail" = 0 ]
