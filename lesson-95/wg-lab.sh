#!/bin/bash
# wg-lab.sh : two throwaway Rocky Linux 10 containers for lesson 95 (VPN with WireGuard).
#   bash wg-lab.sh start    make the private network and the containers wg-a and wg-b, and install the tools
#   bash wg-lab.sh stop     remove the two containers and the network again
# Needs Docker, or Podman as root, on a Linux kernel that has the wireguard module.
# It makes no keys and no wg0.conf: that is your part. Practice only, never on a real server.
set -u
ENGINE=${ENGINE:-$(command -v docker || command -v podman)} || { echo "Install Docker or Podman first."; exit 1; }
# Podman already uses 10.88.0.0 for itself, so there the lab takes another private range.
case "$ENGINE" in *podman) NET=${NET:-10.95.0} ;; *) NET=${NET:-10.88.0} ;; esac
IMAGE=docker.io/rockylinux/rockylinux:10

case "${1:-}" in
start)
  "$ENGINE" network create --subnet "$NET.0/24" wg-lab-net >/dev/null || { echo "Could not make the network. Try another range: NET=10.95.0 bash wg-lab.sh start"; exit 1; }
  for x in a:2 b:3; do
    n=wg-${x%:*}
    "$ENGINE" run -d --name "$n" --hostname "$n" --network wg-lab-net --ip "$NET.${x#*:}" \
      --cap-add NET_ADMIN --memory 512m "$IMAGE" sleep infinity >/dev/null || exit 1
    echo "$n: installing the tools ..."
    "$ENGINE" exec "$n" dnf -y -q install wireguard-tools iproute iputils tcpdump sudo >/dev/null 2>&1 || { echo "$n: the install failed"; exit 1; }
  done
  echo "Ready. Server A is $NET.2 and server B is $NET.3. Open them in two terminals:"
  echo "  $(basename "$ENGINE") exec -it wg-a bash"
  echo "  $(basename "$ENGINE") exec -it wg-b bash"
  ;;
stop)
  "$ENGINE" rm -f wg-a wg-b >/dev/null 2>&1
  "$ENGINE" network rm wg-lab-net >/dev/null 2>&1
  echo "The lab is removed."
  ;;
*) echo "Use: bash wg-lab.sh start   or   bash wg-lab.sh stop"; exit 1 ;;
esac
