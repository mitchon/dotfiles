local map = vim.keymap.set

map('n', '<leader>?', function()
  require("which-key").show({ global = false })
end, { desc = "Buffer Local Keymaps" })

map('n', '<leader>bn', '<cmd>bn<CR>', { desc = 'Next buffer' })
map('n', '<leader>bp', '<cmd>bp<CR>', { desc = 'Previous buffer' })
map('n', '<leader>bd', '<cmd>bd<CR>', { desc = 'Delete buffer' })

map("n", "<leader>tn", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader>td", "<cmd>tabclose<cr>", { desc = "Close Tab" })
map("n", "]t", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "[t", "<cmd>tabprevious<cr>", { desc = "Prev Tab" })

map('n', '<leader>fb', '<cmd>Pick buffers<CR>', { desc = 'Pick buffers' })
map('n', '<leader>ff', '<cmd>Pick files<CR>', { desc = 'Pick files' })
map('n', '<leader>fh', '<cmd>Pick help<CR>', { desc = 'Pick help' })
map('n', '<leader>fk', function() MiniExtra.pickers.keymaps() end, { desc = 'Pick keymaps' })

map('i', '<Tab>', 'pumvisible() ? "<C-n>" : "<Tab>"', { expr = true })
map('i', '<S-Tab>', 'pumvisible() ? "<C-p>" : "<S-Tab>"', { expr = true })
map('i', '<Enter>', 'pumvisible() ? "<C-y>" : "<Enter>"', { expr = true })
map('i', '<Esc>', 'pumvisible() ? "<C-e>" : "<Esc>"', { expr = true })

map("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

map("n", "K", function()
  vim.lsp.buf.hover({
    border = "rounded",
    max_width = 100,
    max_height = 25,
  })
end, { desc = "LSP Hover" })

map("n", "<leader>rm", '<cmd>RenderMarkdown buf_toggle<CR>', { desc = 'Render Markdown' })
map("n", "<leader>ri", function()
  local img = require("image")
  if img.is_enabled() then
    img.disable()
    img.clear()
  else
    img.enable()
  end
end, { desc = "Render Images" })

