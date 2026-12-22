#!/bin/sh
set -eu
scratch=$(mktemp -d)
trap 'rm -f "$scratch/original.mp4"; rmdir "$scratch"' EXIT
curl --fail --location --retry 3 --output "$scratch/original.mp4" 'https://d8j0ntlcm91z4.cloudfront.net/user_38xzZboKViGWJOttwIXH07lWA1P/hf_20261219_063446_68ccfd5d-9635-4181-b37a-ae3913d6ea50.mp4'
ffmpeg -hide_banner -loglevel error -y -i "$scratch/original.mp4" -an -map_metadata -1 -vf 'scale=1600:900:flags=lanczos,format=yuv420p' -c:v libx264 -preset veryfast -crf 19 -threads 4 -g 48 -movflags +faststart ravel-avc.mp4
