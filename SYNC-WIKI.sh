#!/usr/bin/env bash
# Pushes the wiki pages into the real GitHub wiki (the connector cannot write the wiki:
# GitHub's REST API does not expose .wiki repositories). Run from the folder that contains
# mpc-wiki-pages/, in a terminal with GitHub access (HTTPS with your token, or SSH).
set -e
rm -rf wiki-checkout
git clone https://github.com/Kwabratseur/home-heating-mpc.wiki.git wiki-checkout
cp mpc-wiki-pages/*.md wiki-checkout/
cd wiki-checkout
git add -A
git commit -m "Documentation wiki: installation, how it works, module and configuration reference, user guide, troubleshooting" || true
git push
echo "Wiki is live: https://github.com/Kwabratseur/home-heating-mpc/wiki"
