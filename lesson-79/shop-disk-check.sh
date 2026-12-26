#!/bin/bash
# shop-disk-check.sh - warns when the disk of a folder is nearly full, and writes the warning to the journal.
# Used by video 79 (capstone monitoring). Install as /usr/local/sbin/shop-disk-check.sh.
# Safe: it only reads disk use and calls logger.
# shop-disk-check.sh - warn when a folder's disk is nearly full. Usage: shop-disk-check.sh [-t PERCENT] FOLDER
set -euo pipefail
limit=80
[[ ${1:-} == -t ]] && { limit=$2; shift 2; }
dir=${1:?usage: $0 [-t PERCENT] FOLDER}
use=$(df --output=pcent "$dir" | tail -n 1 | tr -dc 0-9)
if (( use >= limit )); then
    logger -p user.err -t shop-disk "$dir is $use percent full (limit $limit)"
    echo "$dir is $use percent full (limit $limit)" >&2
    exit 1
fi
echo "$dir is $use percent full, limit $limit: ok"
