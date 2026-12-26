#!/bin/bash
# lab.sh - the troubleshooting lab: builds a working nginx shop, then breaks it in four ways, one at a time.
# Used by video 74 (Troubleshooting lab).
# WARNING: run it as root on a THROWAWAY machine only. It writes /etc/nginx/conf.d/chai.conf, edits /etc/hosts,
# mounts a small tmpfs on /var/tmp/chai-orders and restarts nginx. "reset" removes it again.
# CloudChai lab 12: four broken servers. Run as root on a THROWAWAY machine with nginx installed.
#   sudo bash lab.sh setup     build the working shop (port 8080)
#   sudo bash lab.sh break N   break it, N = 1 to 4 (one at a time)
#   sudo bash lab.sh check     say what works now
#   sudo bash lab.sh reset     put everything back and remove the lab
set -u
[ "$(id -u)" = 0 ] || { echo "Run with sudo."; exit 1; }
CONF=/etc/nginx/conf.d/chai.conf
SITE=/var/www/chai
ORD=/var/tmp/chai-orders
hosts_set() {  # rewrite in place (works where /etc/hosts is a bind mount)
  grep -v ' shop\.lab$' /etc/hosts > /tmp/chai-hosts; echo "$1 shop.lab" >> /tmp/chai-hosts; cat /tmp/chai-hosts > /etc/hosts; rm -f /tmp/chai-hosts
}
setup() {
  mkdir -p $SITE; echo "<h1>Chai shop</h1>" > $SITE/index.html; chmod 755 $SITE; chmod 644 $SITE/index.html; command -v restorecon >/dev/null && restorecon -R $SITE 2>/dev/null
  cat > $CONF <<X
server {
    listen 8080;
    root $SITE;
}
X
  mkdir -p $ORD
  mountpoint -q $ORD || mount -t tmpfs -o size=50m,nr_inodes=300 tmpfs $ORD
  hosts_set 127.0.0.1
  nginx -t >/dev/null 2>&1 && systemctl enable --now nginx >/dev/null 2>&1; systemctl restart nginx
  echo "Lab ready. Try: bash lab.sh check"
}
brk() {
  case $1 in
  1) cd $ORD && for i in $(seq 1 400); do : > old-$i; done 2>/dev/null; echo "Round 1 is ready: the shop cannot save orders." ;;
  2) sed -i 's/listen 8080;/listn 8080;/' $CONF; systemctl restart nginx 2>/dev/null; echo "Round 2 is ready: the web server is down." ;;
  3) hosts_set 192.0.2.10; echo "Round 3 is ready: the name shop.lab does not work." ;;
  4) if command -v getenforce >/dev/null && [ "$(getenforce)" = Enforcing ]; then chcon -R -t user_home_t $SITE; else chmod 700 $SITE; fi; echo "Round 4 is ready: the page is not shown." ;;
  *) echo "Use break 1, 2, 3 or 4." ;;
  esac
}
check() {
  if (echo order > $ORD/new-order) 2>/dev/null; then rm -f $ORD/new-order; echo "1 save an order : OK"; else echo "1 save an order : FAILED"; fi
  if systemctl is-active --quiet nginx; then echo "2 web server    : OK"; else echo "2 web server    : FAILED"; fi
  c=$(curl -s -o /dev/null -m 3 -w '%{http_code}' http://shop.lab:8080/); [ "$c" = 200 ] && echo "3 the name      : OK" || echo "3 the name      : FAILED ($c)"
  c=$(curl -s -o /dev/null -m 3 -w '%{http_code}' http://127.0.0.1:8080/); [ "$c" = 200 ] && echo "4 the page      : OK" || echo "4 the page      : FAILED ($c)"
}
reset() {
  umount $ORD 2>/dev/null; rmdir $ORD 2>/dev/null; rm -f $CONF; rm -rf $SITE; grep -v " shop\.lab$" /etc/hosts > /tmp/chai-hosts; cat /tmp/chai-hosts > /etc/hosts; rm -f /tmp/chai-hosts; systemctl restart nginx 2>/dev/null; echo "Lab removed."
}
case ${1:-} in setup) setup;; break) brk "${2:-}";; check) check;; reset) reset;; *) echo "Use: setup | break N | check | reset";; esac
