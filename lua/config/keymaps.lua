local has_keymap_set = vim.keymap and vim.keymap.set

local function map(mode, lhs, rhs, opts)
  opts = opts or {}
  if has_keymap_set then
    vim.keymap.set(mode, lhs, rhs, opts)
    return
  end

  local legacy_opts = {
    noremap = true,
    silent = true,
  }

  if type(rhs) == "string" then
    vim.api.nvim_set_keymap(mode, lhs, rhs, legacy_opts)
  end
end

map("n", "<leader>w", "<cmd>w<cr>", { desc = "Write file" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit window" })
map("n", "<leader>Q", "<cmd>qa!<cr>", { desc = "Quit all (force)" })

map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Explorer" })
-- Find keymaps use LazyVim's default snacks.picker (keeps grep on fg, help on fh).
map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Find files" })
map("n", "<leader>fg", function() Snacks.picker.grep() end, { desc = "Live grep" })
map("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Buffers" })
map("n", "<leader>fh", function() Snacks.picker.help() end, { desc = "Help tags" })

map("n", "<leader>gs", "<cmd>Git<cr>", { desc = "Git status (fugitive)" })
map("n", "<leader>gd", "<cmd>Gvdiffsplit<cr>", { desc = "Git diff split" })

map("n", "[d", "<cmd>lua vim.diagnostic.goto_prev()<cr>", { desc = "Prev diagnostic" })
map("n", "]d", "<cmd>lua vim.diagnostic.goto_next()<cr>", { desc = "Next diagnostic" })
map("n", "<leader>dd", "<cmd>lua vim.diagnostic.open_float()<cr>", { desc = "Line diagnostics" })

-- Move by wrapped screen lines when no count is given.
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = "Down (screen line)" })
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = "Up (screen line)" })
