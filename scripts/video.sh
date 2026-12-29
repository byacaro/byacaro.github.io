#!/usr/bin/env bash
# Bereitet ein Video fürs Portfolio auf (klein, überall abspielbar, ohne Metadaten/GPS).
# Aufruf: scripts/video.sh <quelldatei> <platz 1-3> [sekunde fürs vorschaubild]
set -euo pipefail
src=$1
out="$(cd "$(dirname "$0")/.." && pwd)/videos/video$2"
ffmpeg -y -loglevel error -i "$src" -map 0:v:0 -map '0:a:0?' -map_metadata -1 -map_chapters -1 \
  -vf "scale='min(720,iw)':-2,format=yuv420p" -c:v libx264 -preset slow -crf 25 \
  -c:a aac -b:a 128k -movflags +faststart "$out.mp4"
ffmpeg -y -loglevel error -ss "${3:-0.5}" -i "$out.mp4" -frames:v 1 -q:v 4 "$out.jpg"
ls -lh "$out.mp4" "$out.jpg"
