local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({{import = "jovali.plugins"}, {import = "jovali.plugins.lsp"},})

-- Autoload java lsp whilst inside a java buffer
--  vim.cmd [[
--      augroup jdtls_lsp
--      autocmd!
--      autocmd FileType java lua require'jovali.plugins.lsp.jdtls.jdtls_setup'.setup()
--      augroup end
--  ]]

local jdtls_group = vim.api.nvim_create_augroup("JdtlsStartup", {
    clear = true,
})

vim.api.nvim_create_autocmd("FileType", {
    group = jdtls_group,
    pattern = "java",
    callback = function(args)
        if #vim.lsp.get_clients({
            bufnr = args.buf,
            name = "jdtls",
        }) == 0 then
            vim.lsp.start(vim.lsp.config.jdtls, {
                bufnr = args.buf,
            })
        end
    end,
})

-- Catch Java buffers that were opened before the autocmd was registered.
vim.schedule(function()
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_valid(bufnr)
            and vim.bo[bufnr].filetype == "java"
            and vim.api.nvim_buf_is_loaded(bufnr)
            and #vim.lsp.get_clients({
                bufnr = bufnr,
                name = "jdtls",
            }) == 0
        then
            vim.lsp.start(vim.lsp.config.jdtls, {
                bufnr = bufnr,
            })
        end
    end
end)
