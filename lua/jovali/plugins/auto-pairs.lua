return { 
    "jiangmiao/auto-pairs",
    init = function()
        vim.api.nvim_create_autocmd("BufEnter", {
            group = vim.api.nvim_create_augroup("JovaliAutoPairs", { clear = true }),
            callback = function()
                if vim.b.autopairs_loaded or vim.fn.exists("*AutoPairsInit") == 0 then
                    return
                end

                -- Lua callbacks have no rhs for AutoPairsTryInit to wrap. Keep their Enter mapping.
                if vim.fn.maparg("<CR>", "i", false, true).callback then
                    vim.fn.AutoPairsInit()
                end
            end,
        })
    end,
}
