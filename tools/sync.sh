#!/bin/sh
# Copies the shared launchers, skills and LICENSE into each plugin folder. Each plugin folder is
# exactly what goes in its zip, and an AI app only runs files inside the plugin, so these copies are
# committed; tools/check.sh fails if they drift from launchers/ and shared/.
set -e
cd "$(dirname "$0")/.."
for p in chooseweaver-claude chooseweaver-chatgpt-mac chooseweaver-chatgpt-windows; do
  rm -rf "$p/skills" && mkdir -p "$p/skills" && cp -R shared/skills/. "$p/skills/"
  cp LICENSE "$p/LICENSE"
done
# Claude runs one .mcp.json on both Mac and Windows, so it carries both starters.
mkdir -p chooseweaver-claude/scripts
cp launchers/chooseweaver launchers/chooseweaver.cmd chooseweaver-claude/scripts/
# ChatGPT on a Mac starts the Mac starter with sh; on Windows it starts chooseweaver-mcp.exe directly.
mkdir -p chooseweaver-chatgpt-mac/scripts
cp launchers/chooseweaver chooseweaver-chatgpt-mac/scripts/
chmod +x chooseweaver-claude/scripts/chooseweaver chooseweaver-chatgpt-mac/scripts/chooseweaver
