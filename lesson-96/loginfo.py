#!/usr/bin/env python3
"""Count the status codes in a web log."""
import argparse
import sys
from collections import Counter
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(description="Count status codes")
    parser.add_argument("logfile", type=Path)
    parser.add_argument("--min", type=int, default=400, help="show codes from this value")
    args = parser.parse_args()

    if not args.logfile.exists():
        print(f"error: {args.logfile} not found", file=sys.stderr)
        return 2

    counts = Counter()
    for line in args.logfile.read_text().splitlines():
        parts = line.split()
        if len(parts) > 8 and parts[8].isdigit():
            counts[int(parts[8])] += 1

    bad = {c: n for c, n in sorted(counts.items()) if c >= args.min}
    for code, n in bad.items():
        print(f"{code}  {n}")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
