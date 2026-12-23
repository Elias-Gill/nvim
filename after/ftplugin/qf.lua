vim.cmd.packadd("cfilter")

-- Remaps for the QuickFix / Location List
local is_loclist = vim.fn.getwininfo(vim.api.nvim_get_current_win())[1].loclist == 1

local filter, older, newer
if is_loclist then
    filter = "Lfilter"
    older = "lolder"
    newer = "lnewer"
else
    filter = "Cfilter"
    older = "colder"
    newer = "cnewer"
end

local function smart_filter(bang)
    local pattern = vim.fn.input(filter .. (bang and "! " or " "))

    if pattern == "" then
        return
    end

    pattern = (pattern:find("%u") and "\\C" or "\\c") .. pattern
    pattern = pattern:gsub("/", "\\/")

    vim.cmd(filter .. (bang and "!" or "") .. " /" .. pattern .. "/")
end

vim.keymap.set("n", "<CR>", "<CR>", { buffer = true })
vim.keymap.set("n", "q", "<cmd>q<CR>", { buffer = true })
vim.keymap.set("n", "v", "<C-w><CR><C-w>L", { buffer = true })

vim.keymap.set("n", "f", function()
    smart_filter(false)
end, { buffer = true, desc = "Smart filter" })

vim.keymap.set("n", "F", function()
    smart_filter(true)
end, { buffer = true, desc = "Smart filter (exclude)" })

vim.keymap.set("n", "[q", "<cmd>" .. older .. "<CR>", { buffer = true })
vim.keymap.set("n", "]q", "<cmd>" .. newer .. "<CR>", { buffer = true })
