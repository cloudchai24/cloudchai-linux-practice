#!/bin/bash
# bond7-lab.sh : lesson 88. Makes a practice bond from two virtual cables, pulls one, and removes everything again.
# Use it only in a test container (docker run --cap-add NET_ADMIN ...) or on a practice machine. Run it as root.
# It touches only its own names: bond7, veth7, veth7p, veth8, veth8p.
set -eu
for n in bond7 veth7 veth8; do [ -e "/sys/class/net/$n" ] && { echo "$n is already there. Stop."; exit 1; }; done
clean() { ip link del bond7 2>/dev/null || true; ip link del veth7 2>/dev/null || true; ip link del veth8 2>/dev/null || true; }
trap clean EXIT
# Two cables. A pair is ONE cable with two ends, so a bond with a spare needs two pairs.
ip link add veth7 type veth peer name veth7p
ip link add veth8 type veth peer name veth8p
ip link add bond7 type bond mode active-backup miimon 100
ip link set veth7 master bond7
ip link set veth8 master bond7
ip link set veth7p up
ip link set veth8p up
ip link set bond7 up
sleep 1
A=$(cat /sys/class/net/bond7/bonding/active_slave)
echo "Before:"; grep Currently /proc/net/bonding/bond7
ip link set "${A}p" down     # pull the cable of the active port
sleep 1
echo "After pulling the cable of $A:"; grep Currently /proc/net/bonding/bond7
echo "Cleaning up."
