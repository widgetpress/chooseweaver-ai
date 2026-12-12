#!/bin/sh
# Checks: the plugin copies match launchers/ and shared/, the JSON parses, the Claude plugin passes
# Claude's directory validator (when the claude CLI is installed), and the Mac launcher answers as a
# minimal MCP server when ChooseWeaver isn't installed.
set -e
cd "$(dirname "$0")/.."
fail=0
for p in claude chatgpt; do
  for f in chooseweaver chooseweaver.cmd; do cmp -s "launchers/$f" "$p/scripts/$f" || { echo "drift: $p/scripts/$f (run tools/sync.sh)"; fail=1; }; done
  diff -rq shared/skills "$p/skills" >/dev/null || { echo "drift: $p/skills (run tools/sync.sh)"; fail=1; }
  [ -x "$p/scripts/chooseweaver" ] || { echo "not executable: $p/scripts/chooseweaver"; fail=1; }
done
for j in .claude-plugin/marketplace.json claude/.claude-plugin/plugin.json claude/.mcp.json chatgpt/plugin.json chatgpt/mcp.json chatgpt/mcp.windows.json; do
  python3 -c "import json,sys; json.load(open(sys.argv[1]))" "$j" || { echo "bad JSON: $j"; fail=1; }
done
if command -v claude >/dev/null 2>&1; then
  claude plugin validate ./claude --profile directory >/tmp/cw-validate.txt 2>&1 || { cat /tmp/cw-validate.txt; fail=1; }
fi
# The fallback test needs a computer with no ChooseWeaver in /Applications (the launcher looks there first).
if [ -x /Applications/ChooseWeaver.app/Contents/MacOS/chooseweaver-mcp ]; then
  echo "skipped: launcher fallback test (ChooseWeaver is installed here)"
else
  out=$(printf '%s\n' '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-06-18"}}' '{"jsonrpc":"2.0","id":2,"method":"tools/list"}' | HOME=/nonexistent PATH=/usr/bin:/bin sh launchers/chooseweaver)
  case "$out" in *'"id":1,"result"'*'"tools":[]'*) ;; *) echo "launcher fallback failed: $out"; fail=1;; esac
fi
[ $fail = 0 ] && echo "check: ok"
exit $fail
