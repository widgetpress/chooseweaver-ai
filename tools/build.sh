#!/bin/sh
# Builds the upload packages into dist/: the Claude plugin, and the ChatGPT plugin for Mac and for
# Windows (they differ only in mcp.json, because ChatGPT starts a program by plain name only).
set -e
cd "$(dirname "$0")/.."
sh tools/sync.sh
rm -rf dist && mkdir -p dist
(cd chooseweaver-claude && zip -qr ../dist/chooseweaver-claude.zip . -x '.DS_Store')
tmp=$(mktemp -d)
cp -R chatgpt/. "$tmp/mac"; rm -f "$tmp/mac/mcp.windows.json"
(cd "$tmp/mac" && zip -qr "$OLDPWD/dist/chooseweaver-chatgpt-mac.zip" .)
cp -R chatgpt/. "$tmp/win"; mv "$tmp/win/mcp.windows.json" "$tmp/win/mcp.json"; rm -f "$tmp/win/scripts/chooseweaver"
(cd "$tmp/win" && zip -qr "$OLDPWD/dist/chooseweaver-chatgpt-windows.zip" .)
rm -rf "$tmp"
ls -l dist
