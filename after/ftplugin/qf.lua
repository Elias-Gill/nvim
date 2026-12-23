vim.cmd.packadd("cfilter")

local function smart_filter(pattern, bang, filter)
    if pattern == "" then return end

    pattern = (pattern:find("%u") and "\\C" or "\\c") .. pattern
    pattern = pattern:gsub("/", "\\/")

    vim.cmd(filter .. (bang and "!" or "") .. " /" .. pattern .. "/")
end

vim.api.nvim_create_user_command(
    "SmartFilter",
    function(opts) smart_filter(opts.args, opts.bang, "Cfilter") end,
    { nargs = 1, bang = true }
)

vim.api.nvim_create_user_command(
    "LSmartFilter",
    function(opts) smart_filter(opts.args, opts.bang, "Lfilter") end,
    { nargs = 1, bang = true }
)

-- Remaps for the QuickFix / Location List
vim.keymap.set("n", "<CR>", "<CR>", { buffer = true })
vim.keymap.set("n", "q", ":q<CR>", { buffer = true })
vim.keymap.set("n", "v", "<C-w><CR><C-w>L", { buffer = true })

local is_loclist = vim.fn.getwininfo(vim.api.nvim_get_current_win())[1].loclist == 1
if is_loclist then
    vim.keymap.set("n", "f", ":LSmartFilter ", { buffer = true, desc = "Smart filter" })
    vim.keymap.set("n", "F", ":LSmartFilter! ", { buffer = true, desc = "Smart filter (exclude)" })
    vim.keymap.set("n", "[q", ":lolder<CR>", { buffer = true })
    vim.keymap.set("n", "]q", ":lnewer<CR>", { buffer = true })
else
    vim.keymap.set("n", "f", ":SmartFilter ", { buffer = true, desc = "Smart filter" })
    vim.keymap.set("n", "F", ":SmartFilter! ", { buffer = true, desc = "Smart filter (exclude)" })
    vim.keymap.set("n", "[q", ":colder<CR>", { buffer = true })
    vim.keymap.set("n", "]q", ":cnewer<CR>", { buffer = true })
end
