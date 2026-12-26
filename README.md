# Practice files for the CloudChai Linux course

Small scripts that make the same files you see in the videos, so you can type along on your own practice server.

| Lesson | Script | What it makes |
| --- | --- | --- |
| 19. Search text with grep | `make-practice.sh` | the folder `practice`: a web log, a shop log, a config file and 43 small config files |
| 20. Change and report on text | `make-practice.sh` | the same files; make a fresh folder first |
| 22. Three file challenges | `make-mess.sh` | the folder `messy`: 200 mixed files, about 12 MB |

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
