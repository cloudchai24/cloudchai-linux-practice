#!/usr/bin/python3
# report.py - a pretend report program that needs 300 MB of memory.
# Used by video 41 (Swap). Run it with a memory limit to see the kernel stop it:
#   sudo systemd-run --scope -q -p MemoryMax=200M -p MemorySwapMax=0 python3 report.py   (Killed)
#   sudo systemd-run --scope -q -p MemoryMax=200M python3 report.py                      (swap helps, it finishes)
# Safe on a practice server: the limit keeps it from using more than 200 MB of RAM.
# Without a limit it really takes 300 MB.
print("Building the report...", flush=True)
data = bytearray(300 * 1024 * 1024)
for i in range(0, len(data), 4096):
    data[i] = 1
print("The report is finished.")
