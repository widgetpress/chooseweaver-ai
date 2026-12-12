# ChooseWeaver AI

ChooseWeaver is an app for Mac and Windows for writing branching stories (gamebooks), where every choice leads to a page. This repository connects it to AI apps, so an AI can work on the story you have open: read it, draft pages and choices, link branches, find dead ends and show a page as readers will see it.

**Your story stays on your computer.** Every AI app here talks to one small helper, `chooseweaver-mcp`, which comes inside ChooseWeaver and connects only to ChooseWeaver on the same computer. ChooseWeaver holds no AI key and sends nothing anywhere. Nothing happens until you turn on **Settings › AI Apps** in ChooseWeaver.

You don't need to download or build any code: follow the four steps below.

> **Before you start:** you need the ChooseWeaver update that adds **AI Apps** to Settings, and your AI app's desktop app (not the website) on the same Mac or PC.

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
1. Open the Claude desktop app and go to **Plugins**.
2. Choose **Add**, then **Upload plugin**, and pick `chooseweaver-claude.zip`.
3. Start a new chat.

**ChatGPT**
1. Open the ChatGPT desktop app and choose **Plugins › Add › Upload plugin archive**.
2. Pick the file you downloaded (`chooseweaver-chatgpt-mac.zip` or `chooseweaver-chatgpt-windows.zip`).
3. Switch to **Work** and choose **Local** in the composer. ChatGPT uses plugins that run on your computer only there, not in ordinary chats.

**Gemini for Mac**
1. Open **Customize › Connectors › + Add custom app › Local MCP**.
2. Name it `ChooseWeaver`, and for the command paste `/Applications/ChooseWeaver.app/Contents/MacOS/chooseweaver-mcp` (ChooseWeaver's **Copy Setup** button copies it for you).
3. Switch to **Task** mode. Gemini isn't tested with ChooseWeaver yet: see [gemini](gemini/).

### Step 4: Try it

With your story open in ChooseWeaver, ask: "Look at my ChooseWeaver story and tell me where readers get stuck."

Every change the AI makes is saved in your story and is one step of **Edit › Undo** in ChooseWeaver. Turn off **Settings › AI Apps** to stop it at once.

### If the AI says it can't reach ChooseWeaver

- ChooseWeaver must be open, with a story open.
- **Settings › AI Apps** must be on.
- If ChooseWeaver is asking you something (a question on the story window), answer it first.

## Make the zip files yourself

Each plugin is a folder in this repository with the same name as its zip file:

| Folder | Becomes |
|---|---|
| [`chooseweaver-claude`](chooseweaver-claude/) | `chooseweaver-claude.zip` |
| [`chooseweaver-chatgpt-mac`](chooseweaver-chatgpt-mac/) | `chooseweaver-chatgpt-mac.zip` |
| [`chooseweaver-chatgpt-windows`](chooseweaver-chatgpt-windows/) | `chooseweaver-chatgpt-windows.zip` |

To create a plugin yourself, get this repository's code (clone it, or choose **Code › Download ZIP** on this page and unzip it), then zip the **contents** of the plugin's folder into a file with the same name and a `.zip` extension. Or just download the zip from Step 2 above and leave it zipped.

**On a Mac:** open **Terminal**, type `cd ` (with a space), drag the `chooseweaver-ai` folder onto the Terminal window and press Return, then type `sh tools/build.sh` and press Return. All three zips appear in the `dist` folder. (Finder hides the files whose names start with a dot, such as `.mcp.json`, so selecting a folder's contents in Finder would leave them out.)

**On Windows:** open the plugin's folder, select everything in it (Ctrl+A), right-click, choose **Compress to ZIP file**, and name it after the folder, for example `chooseweaver-claude.zip`.

## Other ways in

- **Claude Code:** `/plugin marketplace add widgetpress/chooseweaver-ai`, then `/plugin install chooseweaver@widgetpress`.
- **Any app that runs local MCP servers:** add the helper by hand: [docs/manual-setup.md](docs/manual-setup.md).

## What's in this repository

- `chooseweaver-claude/`, `chooseweaver-chatgpt-mac/`, `chooseweaver-chatgpt-windows/`: the plugins, each exactly what goes in its zip. Each holds its own copies of the starters, skills and LICENSE, because an AI app only runs files inside the plugin.
- `gemini/`: Gemini's by-hand setup.
- `launchers/`: the Mac starter (`chooseweaver`, finds ChooseWeaver and starts its helper) and the Windows starter (`chooseweaver.cmd`).
- `shared/skills/`: skills that teach the AI how to work on a story and how to help with setup.
- `tools/build.sh` builds the zip files into `dist/`; `tools/sync.sh` refreshes the plugins' copies; `tools/check.sh` fails if they drift.
- Releases: run the **Release** workflow from the Actions tab with a version such as `v1.0.1` (or push that tag). It checks, builds the three zips and attaches them to a new release, which the download links above always point to.

MIT licensed. Support: https://chooseweaver.com · Widget Press, Inc.
