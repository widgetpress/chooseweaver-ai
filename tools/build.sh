#!/bin/sh
# Builds the upload zips into dist/: each chooseweaver-* folder becomes chooseweaver-*.zip, with the
# folder's contents at the top of the zip.
set -e
cd "$(dirname "$0")/.."
sh tools/sync.sh
rm -rf dist && mkdir -p dist
for p in chooseweaver-claude chooseweaver-chatgpt-mac chooseweaver-chatgpt-windows; do
  (cd "$p" && zip -qr "../dist/$p.zip" . -x '.DS_Store' -x '*/.DS_Store')
done
ls -l dist
