local auto_hover_enabled = true

local api = vim.api
local group = api.nvim_create_augroup("JovaliAutoHover", { clear = true })
local hover_window
local pending_cursor

local function preview_open()
    local window = vim.b.lsp_floating_preview
    return window and api.nvim_win_is_valid(window)
end

local function schedule_hover(event)
    if not auto_hover_enabled or vim.bo.buftype ~= "" or preview_open() then
        return
    end

    local window = api.nvim_get_current_win()
    local cursor = api.nvim_win_get_cursor(window)
    local changedtick = vim.b.changedtick
    pending_cursor = cursor

    -- A new hold or toggle invalidates the request even at the same position.
    local function is_current()
        return pending_cursor == cursor
            and api.nvim_get_current_win() == window
            and api.nvim_get_current_buf() == event.buf
            and vim.b.changedtick == changedtick
            and vim.fn.mode() == "n"
            and vim.deep_equal(api.nvim_win_get_cursor(window), cursor)
            and not preview_open()
    end

    local function show_hover(err, result)
        if err or not result or not result.contents or not is_current() then
            return
        end

        local lines = vim.lsp.util.convert_input_to_markdown_lines(result.contents)
        if #lines == 0 or (#lines == 1 and not lines[1]:find("%S")) then
            return
        end

        pending_cursor = nil
        local format = result.contents.kind == "plaintext" and "plaintext" or "markdown"
        local _, preview = vim.lsp.util.open_floating_preview(lines, format, {
            anchor_bias = "below",
            border = "rounded",
            focusable = false,
            max_width = 72,
            max_height = 12,
            close_events = { "CursorMoved", "ModeChanged", "BufLeave", "WinLeave" },
        })
        hover_window = preview
    end

    -- CursorHold already waited for updatetime. Keep diagnostics on their own schedule.
    vim.defer_fn(function()
        if is_current() then
            vim.lsp.buf_request(event.buf, "textDocument/hover", function(client)
                return vim.lsp.util.make_position_params(window, client.offset_encoding)
            end, show_hover, vim.noop)
        end
    end, math.max(0, 350 - vim.o.updatetime))
end

api.nvim_create_autocmd("CursorHold", { group = group, callback = schedule_hover })

vim.keymap.set("n", "<M-d>", function()
    auto_hover_enabled = not auto_hover_enabled
    pending_cursor = nil
    if not auto_hover_enabled and hover_window and api.nvim_win_is_valid(hover_window) then
        api.nvim_win_close(hover_window, true)
    end
    vim.notify("Automatic LSP hover " .. (auto_hover_enabled and "enabled" or "disabled"))
end, { desc = "Toggle automatic LSP hover" })
