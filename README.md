# ChooseWeaver AI

Let an AI app help with the story you're writing in [ChooseWeaver](https://chooseweaver.com). It can read your story, draft pages and choices, link branches, find dead ends and show a page the way readers will see it.

**Your story stays on your computer.** The AI app talks only to ChooseWeaver on the same computer. ChooseWeaver holds no AI key and sends nothing anywhere.

You don't need to download or build any code. Pick your AI app below and follow the steps.

> **Before you start:** you need the ChooseWeaver update that adds **AI Apps** to Settings, and the AI app's desktop app on the same Mac or PC (not the website).

---

## Claude

1. **Download the plugin:** [chooseweaver-claude.zip](https://github.com/widgetpress/chooseweaver-ai/releases/latest/download/chooseweaver-claude.zip). Leave it zipped.
2. **Turn on AI Apps in ChooseWeaver.** Open ChooseWeaver and your story, then open Settings (Mac: **ChooseWeaver › Settings…**, Windows: **File › Settings…**) and turn on **AI Apps**.
3. **Add the plugin to Claude.** In the Claude desktop app, open **Plugins**, choose **Add**, then **Upload plugin**, and pick the file you downloaded.
4. **Start a new chat** and ask, for example: *"List the story I have open in ChooseWeaver."*

That's it. Every change Claude makes shows up in your story right away, and **Edit › Undo** in ChooseWeaver takes it back.

## ChatGPT

1. **Download the plugin for your computer:** [Mac](https://github.com/widgetpress/chooseweaver-ai/releases/latest/download/chooseweaver-chatgpt-mac.zip) or [Windows](https://github.com/widgetpress/chooseweaver-ai/releases/latest/download/chooseweaver-chatgpt-windows.zip). Leave it zipped.
2. **Turn on AI Apps in ChooseWeaver**, as in step 2 for Claude.
3. **Add the plugin to ChatGPT.** In the ChatGPT desktop app, open **Plugins**, choose **Add**, then **Upload plugin archive**, and pick the file you downloaded.
4. **Switch to Work and choose Local** in the box where you type, then ask, for example: *"List the story I have open in ChooseWeaver."*

ChatGPT only uses plugins that work with apps on your computer in **Work** chats set to **Local**, not in ordinary chats.

## Gemini (Mac)

Gemini has no plugins yet, so there's nothing to download. See [Gemini setup](gemini/README.md): you paste one line into Gemini once. (Not yet tested with ChooseWeaver.)

---

## If it doesn't work

- Make sure ChooseWeaver is open, with your story open, and **AI Apps** is on.
- Start a **new** chat after adding the plugin. A chat that was already open won't see it.
- Still stuck? Ask the AI *"Help me connect ChooseWeaver"*. The plugin includes setup help. Or contact us at https://chooseweaver.com.

## What Claude or ChatGPT can do

List the story, read a page, add a page, change a page's title, text or ending, add or change a choice, run ChooseWeaver's Check, and open a page in Play. It **can't** delete pages, change pictures, sounds or settings, or publish.

---

## For developers

<details>
<summary>How this repository is built</summary>

- `claude/` is the Claude plugin (the repo root's `.claude-plugin/marketplace.json` lists it), `chatgpt/` the ChatGPT plugin, `gemini/` the Gemini steps, and [`docs/manual-setup.md`](docs/manual-setup.md) adds the helper by hand to any app that runs local MCP servers.
- `launchers/` holds the Mac starter (`chooseweaver`, finds ChooseWeaver and starts its helper `chooseweaver-mcp`) and the Windows starter (`chooseweaver.cmd`). `shared/skills/` holds the skills. Each plugin keeps its own copies, because AI apps only run files inside the plugin: `tools/sync.sh` refreshes them, `tools/check.sh` fails if they drift.
- `tools/build.sh` builds the three zips into `dist/`. Pushing a tag such as `v1.0.1`, or running the Release workflow from the Actions tab, builds them on GitHub and attaches them to a release, which is what the download links above point to.
- Claude Code: `/plugin marketplace add widgetpress/chooseweaver-ai`, then `/plugin install chooseweaver@widgetpress`.

</details>

MIT licensed · Widget Press, Inc.
