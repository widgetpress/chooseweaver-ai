# ChooseWeaver AI

ChooseWeaver is an app for Mac and Windows for writing branching stories (gamebooks), where every choice leads to a page. This repository connects it to AI apps, so an AI can work on the story you have open: read it, draft pages and choices, link branches, find dead ends and show a page as readers will see it.

**Your story stays on your computer.** Every AI app here talks to one small helper, `chooseweaver-mcp`, which comes inside ChooseWeaver and connects only to ChooseWeaver on the same computer. ChooseWeaver holds no AI key and sends nothing anywhere. Nothing happens until you turn on **Settings › AI Apps** in ChooseWeaver.

## Set up

### Step 1: Get ChooseWeaver ready

1. Install ChooseWeaver from the Mac App Store or the Microsoft Store.
2. Open ChooseWeaver and open your story.
3. Choose **Settings…** (Mac: ChooseWeaver menu, ⌘,; Windows: File menu, Ctrl+,) and turn on **AI Apps**.

### Step 2: Download the file for your AI app

Download one file from the [latest release](https://github.com/widgetpress/chooseweaver-ai/releases/latest):

| Your AI app | Download |
|---|---|
| Claude (Mac or Windows) | [chooseweaver-claude.zip](https://github.com/widgetpress/chooseweaver-ai/releases/latest/download/chooseweaver-claude.zip) |
| ChatGPT on a Mac | [chooseweaver-chatgpt-mac.zip](https://github.com/widgetpress/chooseweaver-ai/releases/latest/download/chooseweaver-chatgpt-mac.zip) |
| ChatGPT on Windows | [chooseweaver-chatgpt-windows.zip](https://github.com/widgetpress/chooseweaver-ai/releases/latest/download/chooseweaver-chatgpt-windows.zip) |
| Gemini for Mac | Nothing to download: go to Step 3 |

Leave the file zipped: the AI app takes the .zip as it is.

### Step 3: Add it to your AI app

**Claude**
1. In the Claude desktop app, choose **Plugins › Add › Upload plugin**. (On claude.ai or in Cowork: **Customize › Plugins › Add › Upload plugin**.)
2. Choose `chooseweaver-claude.zip`.
3. Start a new chat.

**ChatGPT**
1. Open the ChatGPT desktop app and choose **Plugins › Add › Upload plugin archive**.
2. Pick the file you downloaded (`chooseweaver-chatgpt-mac.zip` or `chooseweaver-chatgpt-windows.zip`).
3. Switch to **Work** and choose **Local** in the composer. ChatGPT uses plugins that run on your computer only there, not in ordinary chats.

**Gemini for Mac**
1. Open **Customize › Connectors › + Add custom app › Local MCP**.
2. Name it `ChooseWeaver`, and for the command paste `/Applications/ChooseWeaver.app/Contents/MacOS/chooseweaver-mcp` (ChooseWeaver's **Copy Setup** button copies it for you).
3. Switch to **Task** mode. Gemini isn't tested with ChooseWeaver yet: see [gemini/](gemini/).

### Step 4: Try it

With your story open in ChooseWeaver, ask: "Look at my ChooseWeaver story and tell me where readers get stuck."

Every change the AI makes is saved in your story and is one step of **Edit › Undo** in ChooseWeaver. Turn off **Settings › AI Apps** to stop it at once.

### If the AI says it can't reach ChooseWeaver

- ChooseWeaver must be open, with a story open.
- **Settings › AI Apps** must be on.
- If ChooseWeaver is asking you something (a question on the story window), answer it first.

## Make the zip files yourself

The `chooseweaver-claude` folder in this repository **is** the Claude plugin: `chooseweaver-claude.zip` is that folder, zipped. So instead of downloading the zip, you can make it:

1. Get this repository: clone it, or on this page choose **Code › Download ZIP** and unzip it.
2. Find the `chooseweaver-claude` folder inside it.
3. Zip that folder, with a .zip file extension. Mac: right-click it in Finder and choose **Compress "chooseweaver-claude"**. Windows: right-click it and choose **Compress to ZIP file**.
4. You now have `chooseweaver-claude.zip`. Leave it zipped and add it to Claude as in Step 3.

The `chatgpt` folder makes both ChatGPT files, which differ only in how they start the helper on a Mac or on Windows. To make them, run `sh tools/build.sh` in Terminal (Mac) from the repository's folder: it writes all three zip files into `dist/`.

## Other ways in

- **Claude Code:** `/plugin marketplace add widgetpress/chooseweaver-ai`, then `/plugin install chooseweaver@widgetpress`.
- **Any app that runs local MCP servers:** add the helper by hand: [docs/manual-setup.md](docs/manual-setup.md).

## What's in this repository

- `chooseweaver-claude/`: the Claude plugin (zip it to get `chooseweaver-claude.zip`). `chatgpt/`: the ChatGPT plugin. Each holds its own copies of the launchers and skills, because each AI app only runs files inside the plugin.
- `gemini/`: Gemini's by-hand setup.
- `launchers/`: the Mac starter (`chooseweaver`, finds ChooseWeaver and starts its helper) and the Windows starter (`chooseweaver.cmd`).
- `shared/skills/`: skills that teach the AI how to work on a story and how to help with setup.
- `tools/build.sh` builds the zip files into `dist/`; `tools/sync.sh` refreshes the plugins' copies; `tools/check.sh` fails if they drift.

MIT licensed. Support: https://chooseweaver.com · Widget Press, Inc.
