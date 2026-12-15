#!/bin/bash
# usage: combine.sh out.gif <giphy-id> [<giphy-id> ...]
# Plays the GIFs one after another as a single looping GIF, 480px wide.
set -euo pipefail
command -v ffmpeg >/dev/null || { echo "ffmpeg not found: brew install ffmpeg" >&2; exit 1; }
[ $# -ge 2 ] || { echo "usage: combine.sh out.gif <giphy-id> [<giphy-id> ...]" >&2; exit 1; }
out=$1; shift
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
inputs=(); filters=""; i=0
for id in "$@"; do
  curl -sfL -o "$tmp/$i.gif" "https://media.giphy.com/media/$id/giphy.gif"
  inputs+=(-i "$tmp/$i.gif")
  filters+="[$i:v]fps=12,scale=480:270:force_original_aspect_ratio=decrease,pad=480:270:(ow-iw)/2:(oh-ih)/2,setsar=1[v$i];"
  i=$((i+1))
done
concat=""; for ((j=0; j<i; j++)); do concat+="[v$j]"; done
ffmpeg -v error -y "${inputs[@]}" -filter_complex \
  "${filters}${concat}concat=n=$i:v=1:a=0,split[a][b];[a]palettegen=max_colors=128[p];[b][p]paletteuse=dither=bayer:bayer_scale=4" \
  -loop 0 "$out"
