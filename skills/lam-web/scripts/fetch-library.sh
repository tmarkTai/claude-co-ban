#!/usr/bin/env bash
# Download the MotionSites example designs and media shelf from the ORIGINAL
# repository (motionsites-AI/claude-skill) into this skill folder.
#
# Why: those two folders are (c) MotionSites and may not be redistributed as a
# prompt or media collection, so this repo does not ship them. Each user fetches
# them for their own use straight from MotionSites' own GitHub repository.
#
# Usage: bash scripts/fetch-library.sh            (pinned, tested commit)
#        MS_REF=main bash scripts/fetch-library.sh (latest upstream)
set -euo pipefail

REF="${MS_REF:-a57e6d245ec4982fd804db5ac38711569bdfd094}"
BASE="https://raw.githubusercontent.com/motionsites-AI/claude-skill/${REF}/plugins/motionsites-web-builder/skills/motionsites-web-builder"
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Where to save. Default: the skill folder. If it is read-only (Claude.ai and
# Claude desktop mount skills read-only), use a cache folder instead.
# Override with MS_LIB_DIR=/some/path.
if [ -n "${MS_LIB_DIR:-}" ]; then
  SKILL_DIR="$MS_LIB_DIR"
elif ! { mkdir -p "$SKILL_DIR/examples" "$SKILL_DIR/media" 2>/dev/null && [ -w "$SKILL_DIR/examples" ] && [ -w "$SKILL_DIR/media" ]; }; then
  SKILL_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/motionsites-web-builder"
fi

EXAMPLES="INDEX.md 3d-jack-portfolio-hero.md agent-wave.md axon.md facet-glass-hero.md folio-books-hero.md freight-scroll-hero.md honey-bee.md laptop-portfolio.md lumen-roof-hero.md moss-island.md orvante-agency.md reelmark-v2.md smoothie-slider.md vasari-vhs-hero.md vell-lookbook.md wild-pill-hero.md"
MEDIA="MEDIA.md sheet-1.jpg sheet-2.jpg sheet-3.jpg sheet-4.jpg sheet-5.jpg sheet-6.jpg sheet-7.jpg"

mkdir -p "$SKILL_DIR/examples" "$SKILL_DIR/media"
fail=0
get() { # $1 = folder, $2 = file
  if curl -fsSL --retry 2 -o "$SKILL_DIR/$1/$2.part" "$BASE/$1/$2"; then
    mv "$SKILL_DIR/$1/$2.part" "$SKILL_DIR/$1/$2"
  else
    rm -f "$SKILL_DIR/$1/$2.part"; echo "  ! could not download $1/$2" >&2; fail=1
  fi
}
for f in $EXAMPLES; do get examples "$f"; done
for f in $MEDIA; do get media "$f"; done

if [ "$fail" -eq 0 ]; then
  echo "LIBRARY_DIR=$SKILL_DIR"
  echo "MotionSites library downloaded to $SKILL_DIR/{examples,media} (© MotionSites, for building sites only; do not redistribute)."
else
  echo "Some files failed to download. Re-run this script later." >&2
  exit 1
fi
