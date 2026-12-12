#!/bin/sh
# Copies the shared launchers and skills into each plugin folder. The plugin directories need every
# file a plugin runs inside its own folder, so these copies are committed; tools/check.sh fails if
# they drift from launchers/ and shared/.
set -e
cd "$(dirname "$0")/.."
for p in chooseweaver-claude chatgpt; do
  mkdir -p "$p/scripts" "$p/skills"
  cp launchers/chooseweaver launchers/chooseweaver.cmd "$p/scripts/"
  chmod +x "$p/scripts/chooseweaver"
  rm -rf "$p/skills"/*
  cp -R shared/skills/. "$p/skills/"
done
cp LICENSE chooseweaver-claude/LICENSE
cp LICENSE chatgpt/LICENSE
