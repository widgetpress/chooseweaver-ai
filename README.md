# ChooseWeaver AI

ChooseWeaver is an app for Mac and Windows for writing branching stories (gamebooks), where every choice leads to a page. This repository connects it to AI apps, so an AI can work on the story you have open: read it, draft pages and choices, link branches, find dead ends and show a page as readers will see it.

**Your story stays on your computer.** Every AI app here talks to one small helper, `chooseweaver-mcp`, which comes inside ChooseWeaver and connects only to ChooseWeaver on the same computer. ChooseWeaver holds no AI key and sends nothing anywhere. Nothing happens until you turn on **Settings › AI Apps** in ChooseWeaver.

| AI app | How | Folder |
|---|---|---|
| Claude (desktop, Code, Cowork) | Plugin: Plugins › Discover › ChooseWeaver, or upload `chooseweaver-claude.zip` | [`claude/`](claude/) |
| ChatGPT (desktop, Work › Local) | Plugin: Plugins › Add › Upload plugin archive | [`chatgpt/`](chatgpt/) |
| Gemini for Mac (Task mode) | Local MCP server, added once by hand | [`gemini/`](gemini/) |
| Any app with local MCP | Add the helper by hand | [`docs/manual-setup.md`](docs/manual-setup.md) |

## Layout

- `launchers/`: the one Mac starter (`chooseweaver`, finds ChooseWeaver and starts its helper) and Windows starter (`chooseweaver.cmd`).
- `shared/skills/`: skills that teach the AI how to work on a story and how to help with setup.
- `claude/`, `chatgpt/`: the plugins. Each holds its own copies of the launchers and skills, because each AI app only runs files inside the plugin. `tools/sync.sh` refreshes them; `tools/check.sh` fails if they drift.
- `tools/build.sh`: builds the upload zips into `dist/`.

Claude Code users can also install from this repository: `/plugin marketplace add widgetpress/chooseweaver-ai`, then `/plugin install chooseweaver@widgetpress`.

MIT licensed. Support: https://chooseweaver.com · Widget Press, Inc.
