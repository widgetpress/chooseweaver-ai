# Adding ChooseWeaver to an AI app by hand (local MCP server)

The plugins are the easy way. If you'd rather add ChooseWeaver's helper yourself, every AI app that runs local MCP servers needs the same thing: the helper's path.

| Computer | Helper |
|---|---|
| Mac | `/Applications/ChooseWeaver.app/Contents/MacOS/chooseweaver-mcp` |
| Windows | `chooseweaver-mcp.exe` (on your PATH once ChooseWeaver is installed from the Microsoft Store) |

ChooseWeaver's **Settings › AI Apps › Copy Setup** copies the right entry for your computer.

- **Claude desktop:** Settings › Desktop app › Extensions › Local MCP servers › Edit config, then add inside `"mcpServers"`: `"chooseweaver": { "command": "<helper>" }`. Restart Claude.
- **ChatGPT desktop / Codex:** Settings › MCP servers › Add server, type **STDIO**, command `<helper>`, then Restart. Use it in a Work chat set to Local.
- **Gemini for Mac:** Customize › Connectors › + Add custom app › Local MCP, command `<helper>`. Use it in Task mode.
- **Claude Code:** `claude mcp add chooseweaver -- <helper>`.

AI Apps must be on in ChooseWeaver's Settings, and ChooseWeaver must be open with your story.
