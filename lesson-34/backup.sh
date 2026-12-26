#!/bin/bash
# backup.sh - a pretend backup, to practise signals and jobs. It does no real backup.
# Used by video 34 (Processes). It makes the file backup.lock in the current folder,
# sleeps in a loop, and cleans up when it gets the TERM signal (kill PID).
# Safe: the only file it touches is backup.lock in the folder where you run it.
if [ -e backup.lock ]; then
  echo "backup.lock exists. Is a backup running?"
  exit 1
fi
touch backup.lock
trap 'rm backup.lock; echo "cleaned up"; exit' TERM
while true; do
  sleep 1
done
