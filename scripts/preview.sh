#!/usr/bin/env bash
# Renders every SVG in assets/{dark,light} to PNG in ./preview/ for a quick visual check.
# Requires rsvg-convert (librsvg). Run: bash scripts/preview.sh
set -euo pipefail
cd "$(dirname "$0")/.."
for theme in dark light; do
  mkdir -p "preview/$theme"
  for f in assets/$theme/*.svg; do
    rsvg-convert -w 1200 "$f" -o "preview/$theme/$(basename "${f%.svg}").png"
  done
done
echo "previews written to ./preview"
