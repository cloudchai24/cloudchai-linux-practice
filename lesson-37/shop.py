#!/usr/bin/python3
# shop.py - a pretend shop: prints "order N paid" every 5 seconds; every 8th order is an error.
# Used by video 37 (Logs). Install it as /opt/shop/shop.py and start it with shop.service.
# "<3>" at the start of a line is the syslog priority "error" for journald.
# Safe: it only prints text. Needs python3.
import time
n = 0
while True:
    n += 1
    if n % 8 == 0:
        print(f"<3>order {n}: card service timeout", flush=True)
    else:
        print(f"order {n} paid", flush=True)
    time.sleep(5)
