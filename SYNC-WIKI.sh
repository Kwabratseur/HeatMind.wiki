#!/usr/bin/env bash
# Pushes the wiki pages AND the flowchart images into the real GitHub wiki (the connector
# cannot write the wiki: GitHub's REST API does not expose .wiki repositories).
# Run from the folder that contains mpc-wiki-pages/, in a terminal with GitHub access.
set -e
rm -rf wiki-checkout
git clone https://github.com/Kwabratseur/home-heating-mpc.wiki.git wiki-checkout
cp mpc-wiki-pages/*.md wiki-checkout/
mkdir -p wiki-checkout/images
cp mpc-wiki-pages/images/*.svg wiki-checkout/images/
cd wiki-checkout
git add -A
git commit -m "Wiki with embedded flowchart diagrams" || true
git push
echo "Wiki is live: https://github.com/Kwabratseur/home-heating-mpc/wiki"
