# Automatic LSP hover

In Normal mode, pause on a symbol for about 350 ms. Neovim asks the language server
for its signature, return type and documentation. The popup opens below the cursor
when space allows and leaves focus in the editor. Existing diagnostics take priority.

Press **Alt+d** to toggle automatic hover for all buffers in this session. It starts
enabled. To start with it off, set `local auto_hover_enabled = false` at the top
of [hover.lua](../lua/jovali/hover.lua). Press **K** for manual hover even when
automatic hover is off.

The feature uses the built-in LSP client so it needs no extra plugin or
language-specific signature parser. Each server decides which symbols and details
it can describe. The delay leaves the existing diagnostic timing unchanged.
