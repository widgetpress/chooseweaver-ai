# ChooseWeaver for Gemini (Mac)

Gemini for Mac connects to local MCP servers in **Task mode**. It has no plugin format, so you add ChooseWeaver's helper once by hand.

**Status:** not yet tested with ChooseWeaver. Gemini runs local servers inside its own sandbox, and we haven't confirmed that the helper can reach ChooseWeaver from there.

## Set up

1. Install ChooseWeaver, open your story, and turn on **Settings › AI Apps**.
2. In Gemini for Mac, open **Customize › Connectors › + Add custom app › Local MCP**.
3. Name it `ChooseWeaver`, and for the command paste:

   ```
   /Applications/ChooseWeaver.app/Contents/MacOS/chooseweaver-mcp
   ```

   (ChooseWeaver's Copy Setup button copies this line for you.)
4. Switch to **Task** mode (the Chat | Task toggle, or ⌘.) and ask about your story.

Limits, as of December 2026: Mac only, and Task mode is offered to personal Google accounts; work and school accounts may not have it.
