# Practice files for the CloudChai Linux course

Small scripts that make the same files you see in the videos, so you can type along on your own practice server.

| Lesson | Script | What it makes |
| --- | --- | --- |
| 19. Search text with grep | `make-practice.sh` | the folder `practice`: a web log, a shop log, a config file and 43 small config files |
| 20. Change and report on text | `make-practice.sh` | the same files; make a fresh folder first |
| 22. Three file challenges | `make-mess.sh` | the folder `messy`: 200 mixed files, about 12 MB |
| 31. Repositories | `chai-menu.spec` | the recipe for the small demo package chai-menu, version 1.0 or 1.1 (in `lesson-31`) |
| 34. Processes | `helper.py`, `shop.py`, `backup.sh`, `burn.sh` | small programs to make a zombie, practise signals and jobs, and use nice (in `lesson-34`) |
| 37. Logs, journalctl, rsyslog and logrotate | `shop.py`, `shop.service` | a pretend shop that writes orders to the log (in `lesson-37`) |
| 41. Swap | `report.py` | a program that needs 300 MB of memory (in `lesson-41`) |
| 68. Container lab | `rocky-lab-full.txt`, `rocky-quadlet.txt`, `ubuntu-lab-full.txt`, `ubuntu-quadlet.txt` | Container lab: Nginx service (Podman/Quadlet) (in `lesson-68`) |
| 74. Troubleshooting lab | `lab.sh` | builds a working nginx shop and breaks it four ways (in `lesson-74`) |
| 75. The capstone brief and runbook | `shopcheck.sh` | checks the 20 requirements of the capstone server (in `lesson-75`) |
| 76. Capstone, server, users and permissions | `shopcheck.sh` | the same check script (in `lesson-76`) |
| 77. Capstone, storage, network and services | `shopcheck.sh` | the same check script (in `lesson-77`) |
| 78. Capstone, security | `shopcheck.sh` | the same check script (in `lesson-78`) |
| 79. Capstone, backup, restore and monitoring | `shopcheck.sh`, `backup.sh`, `backup-with-acls.sh`, `shop-disk-check.sh` | check script, backup script, the same with ACLs, and a disk check (in `lesson-79`) |
| 81. Practise under exam conditions | `drill-setup.sh`, `drillcheck.sh`, `reset.sh` | set up, check and reset the six-task drill (in `lesson-81`) |
| 82. From course to job | `mapad.sh`, `skills.txt`, `ad.txt`, `README.example.md` | maps a made-up job advert to course videos, plus an example README (in `lesson-82`) |
| 87. Central logins: LDAP, sssd and FreeIPA | `zoe.ldif`, `sssd.conf` | one person for a test directory, and an example sssd client file (in `lesson-87`) |
| 88. Network bonding, bridges and VLANs | `bond7-lab.sh`, `60-bond.yaml` | a practice bond on virtual cables that cleans up after itself, and an example netplan file (in `lesson-88`) |
| 89. Kernel modules and kernel parameters | `90-lab.conf`, `90-forward.conf`, `91-typo.conf`, `lab.conf`, `dummy.conf` | small example files for sysctl.d, modprobe.d and modules-load.d (in `lesson-89`) |
| 90. Performance profiles with tuned | `chai-web/tuned.conf`, `mine/tuned.conf` | your own tuned profile, and one answer to the practical part (in `lesson-90`) |
| 91. Certificates and TLS | `san.ext` | the two extra lines (names, not a CA) used when the practice CA signs the shop certificate (in `lesson-91`) |
| 92. A real web server: nginx and Apache | `chai.conf`, `chai-apache.conf`, `app.py`, `tea-cake.conf` | three sites in nginx, the same in Apache, the small program behind the proxy, and one answer to the practical part (in `lesson-92`) |
| 95. WireGuard VPN | `wg-lab.sh`, `wg0-server-a.conf`, `wg0-server-b.conf` | WireGuard VPN lab scripts (in `lesson-95`) |
| 96. Python for administrators | `access.log`, `loginfo.py` | Python for administrators log analysis (in `lesson-96`) |

## Lessons with their own folder

The files for lesson 31 and for lessons 34 and later are in the folder `lesson-NN`. Download one file at a time, for example:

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
