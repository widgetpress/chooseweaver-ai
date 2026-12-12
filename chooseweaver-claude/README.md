# ChooseWeaver for Claude

ChooseWeaver is an app for Mac and Windows for writing branching stories (gamebooks), where every choice leads to a page. This plugin lets Claude work on the story you have open in ChooseWeaver: read it, draft pages and choices, link branches, find dead ends and show a page as readers will see it.

**Your story stays on your computer.** Claude talks to ChooseWeaver through a small helper that comes with the ChooseWeaver app and connects only to ChooseWeaver on the same computer. ChooseWeaver holds no AI key and sends nothing anywhere. Nothing happens until you turn on AI Apps in ChooseWeaver's Settings, and turning it off stops it at once.

## Set up

1. Install ChooseWeaver from the Mac App Store or the Microsoft Store, open your story, and turn on **Settings › AI Apps**.
2. Add this plugin in the Claude app: **Plugins › Discover**, find **ChooseWeaver**, and select **Add**. Or download [chooseweaver-claude.zip](https://github.com/widgetpress/chooseweaver-ai/releases/latest/download/chooseweaver-claude.zip) and upload it: **Plugins › Add › Upload plugin**. Or, in Claude Code: `/plugin install chooseweaver@widgetpress` after `/plugin marketplace add widgetpress/chooseweaver-ai`.
3. Start a new chat and ask, for example: "Look at my story and tell me where readers get stuck."

Every change Claude makes is saved in your story and is one step of Edit › Undo.

## What Claude can and can't do

Claude can list the story, read a page, add a page, edit a page's title, text or ending, add or change a choice, run ChooseWeaver's Check, and open a page in Play. It can't delete pages, change pictures, sounds or settings, or publish.

## What this plugin contains and runs

- `.mcp.json` starts `scripts/chooseweaver` (Mac) or `scripts/chooseweaver.cmd` (Windows).
- **Mac:** `scripts/chooseweaver` looks for ChooseWeaver in /Applications, then ~/Applications, then with Spotlight by its app ID (`com.widgetpress.ChooseWeaver`), and starts the helper inside it (`ChooseWeaver.app/Contents/MacOS/chooseweaver-mcp`). If ChooseWeaver isn't there, the script answers Claude itself with no tools and a note on how to set up.
- **Windows:** `scripts/chooseweaver.cmd` starts `chooseweaver-mcp.exe`, which the Microsoft Store version of ChooseWeaver puts on your PATH.
- Two skills: `chooseweaver` (how to work on a story with the tools) and `chooseweaver-setup` (what to check when the tools aren't connected).

The scripts read no files, write nothing and make no network connections. The helper they start belongs to ChooseWeaver and connects only to the ChooseWeaver app on the same computer.

## Support

https://chooseweaver.com · Widget Press, Inc.
