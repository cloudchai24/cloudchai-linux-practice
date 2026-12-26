# Practice files for the CloudChai Linux course

Small scripts that make the same files you see in the videos, so you can type along on your own practice server.

| Lesson | Script | What it makes |
| --- | --- | --- |
| 19. Search text with grep | `make-practice.sh` | the folder `practice`: a web log, a shop log, a config file and 43 small config files |
| 20. Change and report on text | `make-practice.sh` | the same files; make a fresh folder first |
| 22. Three file challenges | `make-mess.sh` | the folder `messy`: 200 mixed files, about 12 MB |
| 34. Processes | `helper.py`, `shop.py`, `backup.sh`, `burn.sh` | small programs to make a zombie, practise signals and jobs, and use nice (in `lesson-34`) |
| 37. Logs, journalctl, rsyslog and logrotate | `shop.py`, `shop.service` | a pretend shop that writes orders to the log (in `lesson-37`) |
| 41. Swap | `report.py` | a program that needs 300 MB of memory (in `lesson-41`) |
| 74. Troubleshooting lab | `lab.sh` | builds a working nginx shop and breaks it four ways (in `lesson-74`) |
| 75. The capstone brief and runbook | `shopcheck.sh` | checks the 20 requirements of the capstone server (in `lesson-75`) |
| 76. Capstone, server, users and permissions | `shopcheck.sh` | the same check script (in `lesson-76`) |
| 77. Capstone, storage, network and services | `shopcheck.sh` | the same check script (in `lesson-77`) |
| 78. Capstone, security | `shopcheck.sh` | the same check script (in `lesson-78`) |
| 79. Capstone, backup, restore and monitoring | `shopcheck.sh`, `backup.sh`, `backup-with-acls.sh`, `shop-disk-check.sh` | check script, backup script, the same with ACLs, and a disk check (in `lesson-79`) |
| 81. Practise under exam conditions | `drill-setup.sh`, `drillcheck.sh`, `reset.sh` | set up, check and reset the six-task drill (in `lesson-81`) |
| 82. From course to job | `mapad.sh`, `skills.txt`, `ad.txt`, `README.example.md` | maps a made-up job advert to course videos, plus an example README (in `lesson-82`) |

## Lessons with their own folder

The files for lessons 34 and later are in the folder `lesson-NN`. Download one file at a time, for example:

```
curl -fLO https://raw.githubusercontent.com/cloudchai24/cloudchai-linux-practice/main/lesson-74/lab.sh
less lab.sh
```

**Warning:** `lab.sh`, `drill-setup.sh`, `drillcheck.sh`, `reset.sh` and `burn.sh` change or load a system. Use them only on a throwaway practice server or virtual machine, never on a real one. The first lines of each file say what it does.

## Get the files

On your practice server, download one script, read it, and run it:

```
curl -fLO https://raw.githubusercontent.com/cloudchai24/cloudchai-linux-practice/main/make-practice.sh
less make-practice.sh
bash make-practice.sh
cd practice
```

For lesson 22, use `make-mess.sh` in the same way, and then `cd messy`.

Reading a script before you run it is a good habit with every script from the internet.

## Good to know

- The scripts need no sudo and no internet. They stop if the folder is already there, so they don't overwrite your work.
- `make-mess.sh` can take up to a minute. It's finished when it says `messy is ready: 200 files.`
- To start again, give another name: `bash make-practice.sh practice2`.
- In lesson 20 you change some files. That's why a fresh folder is a good start.
- The folder `practice` here holds the finished files, if you only want to look at them.
- All data is invented: no real visitors, orders or servers. The IP addresses in the web log are reserved for examples (RFC 5737).
- Tested on Rocky Linux 10 and Ubuntu Server 26.04.

Made for the course by CloudChai on YouTube: @thecloudchai
