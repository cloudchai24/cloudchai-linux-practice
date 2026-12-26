#!/bin/bash
# make-mess.sh - builds one messy folder with 200 files, for lesson 22 of the CloudChai Linux course.
# Use:  bash make-mess.sh          makes the folder "messy" where you are
#       bash make-mess.sh test2    makes the folder "test2"
# It never touches a folder that exists already. It needs no internet, no sudo and about 12 MB.
# The files are the same on every run (fixed seed). Their dates are counted back from now,
# so "older than 7 days" finds the same files on any day.
set -e
export LC_ALL=C
dir=${1:-messy}
if [ -e "$dir" ]; then echo "$dir is already there. Rename it first, or give another name."; exit 1; fi
mkdir -p "$dir"; cd "$dir"

seed=2026
rnd() { seed=$(( seed * 16807 % 2147483647 )); n=$(( seed % $1 )); }       # n = 0 .. $1-1
age() { touch -d "$2 days ago 2 hours ago" "$1"; }                         # age FILE DAYS

photo() {   # photo NAME DAYS: a JPEG header and random bytes, so it can't be compressed
  rnd 30000
  { printf '\377\330\377\340\000\020JFIF\000\001\001\000\000\001\000\001\000\000'
    awk -v x="$seed" -v n="$((n + 10000))" 'BEGIN { for (i = 0; i < n; i++) { x = x * 16807 % 2147483647; printf "%c", 1 + int(x / 8) % 255 } }'
  } > "$1"; age "$1" "$2"; }
log() {     # log NAME DAYS
  rnd 2000
  awk -v x="$seed" -v n="$((n + 1500))" 'function r(m) { x = x * 16807 % 2147483647; return x % m }
    BEGIN { split("INFO INFO INFO INFO WARN ERROR", l, " "); split("login order payment search upload", w, " ")
      for (i = 0; i < n; i++) printf "%02d:%02d:%02d %s %s from 10.0.%d.%d took %d ms\n", int(i * 24 / n), r(60), r(60), l[r(6) + 1], w[r(5) + 1], r(4), 1 + r(250), r(900) }' > "$1"
  age "$1" "$2"; }
note()  { rnd 900000; printf 'Notes, number %s\nCall the supplier about order %s.\n' "$1" "$n" > "$1"; age "$1" "$2"; }
sales() { echo 'day,cups,total' > "$1"; for d in 1 2 3 4 5; do rnd 900; echo "$d,$n,$((n * 3))" >> "$1"; done; age "$1" "$2"; }
conf()  { rnd 60000; printf 'name=%s\nport=%s\n' "$1" "$n" > "$1"; age "$1" "$2"; }

# 60 photos: 52 end with .jpg, 8 with .JPG (4 of the 60 are copies, made below)
for i in $(seq 1 49); do rnd 300; photo "$(printf 'IMG_%04d.jpg' "$i")" $((n + 10)); done
for i in $(seq 1 7);  do rnd 300; photo "$(printf 'DSC_%04d.JPG' "$i")" $((n + 10)); done
# 50 logs: 36 are older than 7 days, 14 are not
for i in $(seq 1 30); do rnd 50; log "$(printf 'app-%02d.log' "$i")" $((n + 9)); done
for i in $(seq 1 6);  do rnd 50; log "web server $i.log" $((n + 9)); done
for i in $(seq 31 44); do rnd 6; log "$(printf 'app-%02d.log' "$i")" "$n"; done
# 40 notes, 25 tables, 22 config files (1 note and 1 table are copies, made below)
for i in $(seq 1 38); do rnd 300; note "$(printf 'notes_%02d.txt' "$i")" $((n + 10)); done
note 'notes_12 (1).txt' 20                                                 # looks like a copy, but isn't one
for i in $(seq 1 24); do rnd 300; sales "$(printf 'sales_%02d.csv' "$i")" $((n + 10)); done
for i in $(seq 1 22); do rnd 300; conf "$(printf 'shop-%02d.conf' "$i")" $((n + 10)); done
# 3 files without an ending
photo scan0001 40; sales export 41; note todo 42
# 6 real copies, in 5 groups
cp IMG_0004.jpg 'IMG_0004 (1).jpg'; cp IMG_0011.jpg 'beach final.jpg'
cp IMG_0023.jpg 'IMG_0023 copy.jpg'; cp IMG_0023.jpg 'new photo.JPG'
cp notes_07.txt 'notes_07 (1).txt'; cp sales_03.csv sales_latest.csv
for f in 'IMG_0004 (1).jpg' 'beach final.jpg' 'IMG_0023 copy.jpg' 'new photo.JPG' 'notes_07 (1).txt' sales_latest.csv; do age "$f" 12; done
# 14 files that nobody changed for more than a year
for i in 02 05 09 14 21 30; do age "notes_$i.txt" $((400 + 10#$i * 9)); done
for i in 06 10 18; do age "sales_$i.csv" $((420 + 10#$i * 9)); done
for i in 0008 0015 0031 0040; do age "IMG_$i.jpg" $((500 + 10#$i * 5)); done
age shop-07.conf 900

echo "$dir is ready: $(ls | wc -l) files."
