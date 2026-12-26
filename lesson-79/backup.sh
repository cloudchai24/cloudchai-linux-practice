#!/bin/bash
# backup.sh - the backup script from the automation lab (video 64), used again in video 79 (capstone backup).
# Makes a dated .tar.gz of a folder and keeps only the newest few. -n = dry run.
# Safe: it writes only into the destination folder you give it, and deletes only old archives of the same name there.
# backup.sh - make a dated archive of a folder and keep only the newest few
set -euo pipefail

usage() {
    echo "Usage: $0 [-n] [-k KEEP] -s SOURCE -d DEST" >&2
    exit 2
}
die() { echo "backup: $*" >&2; exit 1; }
log() { echo "$(date +%H:%M:%S) $*"; }

dry=no
keep=3
while getopts "nk:s:d:" opt; do
    case "$opt" in
        n) dry=yes ;;
        k) keep=$OPTARG ;;
        s) src=$OPTARG ;;
        d) dest=$OPTARG ;;
        *) usage ;;
    esac
done
[[ -n ${src:-} && -n ${dest:-} ]] || usage
[[ $keep =~ ^[1-9][0-9]*$ ]] || die "KEEP must be a number, 1 or more"
[[ -d $src ]] || die "source $src is not a folder"
mkdir -p "$dest"

name=$(basename "$src")
stamp=$(date +%Y-%m-%d_%H%M%S)
final="$dest/$name-$stamp.tar.gz"

if [[ $dry == yes ]]; then
    log "dry run: would write $final"
    exit 0
fi

tmp=$(mktemp "$dest/.partial.XXXXXX")
trap 'rm -f "$tmp"' EXIT

log "archiving $src"
tar -czf "$tmp" -C "$(dirname "$src")" "$name"
tar -tzf "$tmp" > /dev/null || die "the archive is damaged"
mv "$tmp" "$final"
log "wrote $final"

mapfile -t old < <(ls -1t "$dest/$name"-*.tar.gz | tail -n +$((keep + 1)))
for f in "${old[@]}"; do
    log "removing old $(basename "$f")"
    rm -- "$f"
done
