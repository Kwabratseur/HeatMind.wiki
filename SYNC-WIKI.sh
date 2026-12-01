#!/usr/bin/env bash
# SYNC-WIKI.sh — push the wiki pages in this folder (plus flowchart images) to the real
# GitHub wiki of Kwabratseur/HeatMind. Run from THIS folder, in a terminal with GitHub
# write access (your own PAT in the git credential store; the Vibe GitHub App cannot
# write .wiki repositories — the REST API does not expose them).
#
# The pages here are a copy of docs/wiki/ in the main repo (branch release), with the
# flowchart links rewritten from ../flowcharts/X.svg to images/X.svg so they work on the
# wiki. After changing docs/wiki in the main repo, re-run:
#   for f in docs/wiki/*.md; do sed 's|](\.\./flowcharts/|](images/|g' "$f" > wiki-sync/$(basename "$f"); done
#   cp docs/flowcharts/*.svg wiki-sync/images/
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
rm -rf "$HERE/wiki-checkout"
git clone https://github.com/Kwabratseur/HeatMind.wiki.git "$HERE/wiki-checkout"
cp "$HERE"/*.md "$HERE/wiki-checkout/"
mkdir -p "$HERE/wiki-checkout/images"
cp "$HERE"/images/*.svg "$HERE/wiki-checkout/images/"
cd "$HERE/wiki-checkout"
git add -A
git commit -m "Sync wiki with docs/wiki @ release (HACS integration, cooling, appliances, updater)" || echo "nothing to commit"
git push
echo "Wiki live: https://github.com/Kwabratseur/HeatMind/wiki"
