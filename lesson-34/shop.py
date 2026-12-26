#!/usr/bin/python3
# shop.py - starts ./helper.py as a child process, then sleeps for 15 minutes.
# Used by video 34 (Processes). Kill the child (helper.py) while shop.py keeps sleeping:
# the child becomes a zombie, because its parent never collects it. Look for <defunct> in ps aux.
# Safe: it only starts helper.py from the same folder. Needs python3.
import subprocess, time
helper = subprocess.Popen(["./helper.py"])
time.sleep(900)
