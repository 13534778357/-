#!/bin/bash
# Analyze a reference video for prompt reverse engineering.
# Usage: analyze-video.sh <video.mp4> <outdir>
# Outputs ffprobe facts, audio levels, and one frame per second.
set -e
VIDEO="$1"
OUT="$2"
if [ -z "$VIDEO" ] || [ -z "$OUT" ]; then
  echo "Usage: analyze-video.sh <video.mp4> <outdir>"
  exit 1
fi
mkdir -p "$OUT"
echo "== probe =="
ffprobe -v error -show_entries format=duration,size -show_entries stream=width,height,codec_name,r_frame_rate -of default=noprint_wrappers=1 "$VIDEO"
echo "== audio =="
ffmpeg -i "$VIDEO" -vn -sn -dn -af volumedetect -f null /dev/null 2>&1 | grep -E "mean_volume|max_volume" || echo "no audio track found"
echo "== frames 1fps =="
ffmpeg -y -v error -i "$VIDEO" -vf "fps=1,scale=540:-1" "$OUT/f_%02d.jpg"
ls "$OUT"
