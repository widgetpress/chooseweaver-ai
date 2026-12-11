# ChooseWeaver for ChatGPT

Lets ChatGPT work on the story you have open in ChooseWeaver: read it, draft pages and choices, link branches, find dead ends and show a page as readers will see it. Your story stays on your computer: ChatGPT talks to a small helper that comes with ChooseWeaver and connects only to ChooseWeaver on the same computer.

## Set up

1. Install ChooseWeaver, open your story, and turn on **Settings › AI Apps**.
2. In the ChatGPT desktop app, choose **Plugins › Add › Upload plugin archive** and pick the ChooseWeaver plugin for your computer (`chooseweaver-chatgpt-mac.zip` or `chooseweaver-chatgpt-windows.zip`).
3. Switch to **Work**, choose **Local** in the composer, and ask, for example: "Look at my ChooseWeaver story and tell me where readers get stuck."

ChatGPT runs plugins that use your computer only in Work chats set to Local, not in ordinary chats.

## What it contains and runs

- `plugin.json` and `mcp.json` (the Mac package starts `scripts/chooseweaver` with `sh`; the Windows package starts `chooseweaver-mcp.exe`, which ChooseWeaver from the Microsoft Store puts on your PATH).
- `scripts/chooseweaver` finds ChooseWeaver on a Mac (Applications, or Spotlight by the app ID `com.widgetpress.ChooseWeaver`) and starts its helper; if ChooseWeaver isn't there, it answers with no tools and a setup note.
- Two skills: working on a story, and setting up.

The scripts read no files, write nothing and make no network connections.
