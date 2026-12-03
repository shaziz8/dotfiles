#!/usr/bin/env bash
read -rp "Enter URL: " url
[ -z "$url" ] && { echo "No URL given."; exit 1; }

yt-dlp \
  --write-auto-subs --sub-langs "en-orig" \
  --embed-subs --embed-thumbnail \
  --merge-output-format mkv \
  "$url"
