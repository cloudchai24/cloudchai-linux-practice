#!/bin/bash
# mapad.sh - maps the words of a job advert to the course videos.
# Used by video 82 (From course to job). Usage: bash mapad.sh ad.txt skills.txt
# skills.txt has one line per topic: the word, then the video numbers.
# -w means whole words only, so "git" does not match inside "digital".
# Safe: it only reads the two files.
while read -r word videos; do
  grep -qiw -- "$word" "$1" && echo "$word: videos $videos"
done < "$2"
