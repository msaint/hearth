#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
shasum -a 256 -c <(grep '  Crackle.wav$' Media.sha256)
if [[ -s Hearth.mp4 ]]; then
  echo "Keeping the existing Hearth.mp4"
  exit 0
fi
if [[ $# != 1 || ! -f "$1" || ! -s "$1" ]]; then
  echo 'Usage from project root: ./Setup.sh "/path/to/movie.mp4"' >&2
  exit 1
fi
cp -n "$1" Hearth.mp4
test -s Hearth.mp4
echo 'Movie ready. Open Hearth.xcodeproj.'
