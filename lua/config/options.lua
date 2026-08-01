local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.ignorecase = true
opt.smartcase = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.updatetime = 250
opt.timeoutlen = 300
opt.splitright = true
opt.splitbelow = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = true
opt.linebreak = true
opt.breakindent = true
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.autoread = true
opt.autowrite = true
opt.autowriteall = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true
opt.winborder = "single"

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  command = "checktime",
})

local function set_float_highlights()
  -- Dark, readable hover/signature popup colors.
  vim.api.nvim_set_hl(0, "CodexHoverNormal", { bg = "#1f2335", fg = "#e5e9f0" })
  vim.api.nvim_set_hl(0, "CodexHoverBorder", { fg = "#7aa2f7", bg = "#1f2335" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#1f2335", fg = "#e5e9f0" })
  vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#7aa2f7", bg = "#1f2335" })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = set_float_highlights,
})

set_float_highlights()

vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, {
  border = "single",
  focusable = true,
  max_width = 100,
  max_height = 25,
  winhighlight = "NormalFloat:CodexHoverNormal,FloatBorder:CodexHoverBorder",
})

vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers.signature_help, {
  border = "single",
  focusable = true,
  max_width = 100,
  max_height = 20,
  winhighlight = "NormalFloat:CodexHoverNormal,FloatBorder:CodexHoverBorder",
})
