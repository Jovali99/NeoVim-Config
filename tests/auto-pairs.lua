-- From the repository root, run `nvim -l tests/auto-pairs.lua` with auto-pairs installed.
local api = vim.api
local plugin = dofile("lua/jovali/plugins/auto-pairs.lua")
if plugin.init then
    plugin.init()
end
vim.opt.runtimepath:prepend(vim.fn.stdpath("data") .. "/lazy/auto-pairs")
vim.cmd.runtime("plugin/auto-pairs.vim")
assert(vim.fn.exists("*AutoPairsTryInit") == 1, "Missing auto-pairs plugin")

api.nvim_set_current_buf(api.nvim_create_buf(true, false))
assert(vim.fn.maparg("<CR>", "i"):find("AutoPairsReturn", 1, true))

-- Telescope enters a scratch buffer before assigning its prompt mappings.
local function confirm() end
vim.keymap.set("i", "<CR>", confirm)
api.nvim_set_current_buf(api.nvim_create_buf(false, true))
assert(vim.fn.maparg("<CR>", "i", false, true).callback == confirm)
assert(vim.fn.maparg("(", "i"):find("AutoPairsInsert", 1, true))
