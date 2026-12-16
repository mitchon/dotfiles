vim.g.mapleader = " "
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.o.expandtab = true

vim.o.number = true
vim.o.relativenumber = true
vim.o.scrolloff = 8
vim.o.showmode = false
vim.o.signcolumn = "yes"
vim.o.showtabline = 2
vim.o.undofile = true
vim.o.updatetime = 50
vim.o.wrap = false
vim.o.clipboard = "unnamedplus"
vim.o.winborder = "rounded"
vim.o.pumborder = 'rounded'
vim.cmd.colorscheme("gruvbox")

require('vim._core.ui2').enable()

vim.diagnostic.config({
  update_in_insert = true,
  virtual_text = true,
  severity_sort = true,
})

--vim.o.autocomplete = true
--vim.o.autocompletedelay = 250
vim.o.completeopt = 'menuone,noselect,fuzzy,nosort'
--vim.o.complete = '.,w,b,o'

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('my.lsp.completion', { clear = true }),
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, {
        autotrigger = true, -- автоматический показ при вводе
      })
    end
  end,
})


