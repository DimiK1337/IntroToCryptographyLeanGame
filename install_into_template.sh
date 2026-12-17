#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then
  echo 'Usage: ./install_into_template.sh /path/to/GameSkeleton-derived-repository' >&2
  exit 2
fi
DEST="$1"
if [[ ! -f "$DEST/lakefile.lean" ]]; then
  echo 'Expected a Lean GameSkeleton repository with lakefile.lean at destination' >&2
  exit 2
fi
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$DEST/Game" "$DEST/Practice"
cp -r "$SRC/Game/." "$DEST/Game/"
cp -r "$SRC/Practice/." "$DEST/Practice/"
cp "$SRC/Game.lean" "$DEST/Game.lean"
cp "$SRC/LEVEL_INDEX.md" "$DEST/LEVEL_INDEX.md"
echo 'Files copied. In the destination project, run: lake update -R && lake build'
