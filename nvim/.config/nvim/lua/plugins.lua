local gh = function(repo)
    return "https://github.com/" .. repo
end

vim.pack.add({
    gh("nvim-mini/mini.nvim"),
    gh("folke/which-key.nvim"),
    gh("lewis6991/gitsigns.nvim"),
    gh("ellisonleao/gruvbox.nvim"),
    gh("nvim-treesitter/nvim-treesitter"),
    gh("neovim/nvim-lspconfig"),
    gh("mason-org/mason.nvim"),
    gh("mason-org/mason-lspconfig.nvim"),
    gh("AlexandrosAlexiou/kotlin.nvim"),
    gh("stevearc/oil.nvim"),
    gh("folke/trouble.nvim"),
    gh('nvim-neotest/nvim-nio'),
    gh("mfussenegger/nvim-dap"),
    gh('rcarriga/nvim-dap-ui'),
    gh('theHamsta/nvim-dap-virtual-text'),
    gh('jay-babu/mason-nvim-dap.nvim'),
    gh('meanderingprogrammer/render-markdown.nvim'),
    gh('3rd/image.nvim'),
    gh('rafamadriz/friendly-snippets')
}, { confirm = false, load = true })

require("gruvbox").setup({
  overrides = {
    Pmenu = { bg = "NONE" },
    PmenuBorder = { fg = "#928374", bg = "NONE" },
    PmenuSbar = { bg = "NONE" },
    NormalFloat = { bg = "NONE" },
    FloatBorder = { fg = "#928374", bg = "NONE" },
  },
})

require("mini.icons").setup()
require("mini.pairs").setup()
require("mini.surround").setup()
require("mini.pick").setup()
require("mini.extra").setup()
require('mini.notify').setup({
  content = {
    format = function(notif)
      return notif.msg
    end,
  },
})
require("mini.cmdline").setup({
  autocorrect = { enable = false }
})
require('mini.statusline').setup()
require("mini.indentscope").setup({
    symbol = '│',
    options = { try_as_border = true },
})
local snippets = require('mini.snippets')
snippets.setup({
  snippets = {
    snippets.gen_loader.from_lang(),
  },
})
snippets.start_lsp_server()

local completion = require('mini.completion')
completion.setup({
  lsp_completion = {
    process_items = function(items, base)
      return completion.default_process_items(items, base, {filtersort = "fuzzy"})
    end
  }
})

require("which-key").setup({ win = { border = "rounded" } })

require("gitsigns").setup({
    current_line_blame = true,
    current_line_blame_opts = {
        delay = 300,
    },
})

require("oil").setup()

require("nvim-treesitter").install({
        'c',
        'lua',
        'vim',
        'vimdoc',
        'nix',
        'yaml',
        'markdown',
        'markdown_inline',
        'kotlin',
        'html',
        'latex',
})


local dap = require("dap")
local dapui = require("dapui")

require('mason').setup()

require("mason-nvim-dap").setup({
  ensure_installed = { "lua" },
  automatic_installation = true,
})

dapui.setup()
require("nvim-dap-virtual-text").setup({})

dap.listeners.before.attach.dapui_config = function() dapui.open() end
dap.listeners.before.launch.dapui_config = function() dapui.open() end
dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

require('mason-lspconfig').setup({
    ensure_installed = { 'kotlin_lsp', 'lua_ls', 'markdown_oxide' },
    automatic_enable = {
        exclude = { 'kotlin_lsp' },
    },
})

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      diagnostics = { globals = { 'vim' } },
      workspace = {
        checkThirdParty = false,
        library = vim.api.nvim_get_runtime_file('', true),
      },
      telemetry = { enable = false },
    },
  },
})

vim.lsp.enable('nixd')

require('trouble')
require('kotlin').setup({
  dap = {
    console = "externalTerminal",
  },
  jdk_for_symbol_resolution = os.getenv("JAVA_HOME"),
  jvm_args = { '-Xmx4g' },
  inlay_hints = {
    enabled = true,
  },
})

local image = require('image')
image.setup({
  backend = "sixel",
  processor = "magick_cli",
  integrations = {
    markdown = {
      clear_in_insert_mode = true,
      -- only_render_image_at_cursor = true,
      only_render_image_at_cursor_mode = "inline",
    },
    html = {
      enabled = false,
    },
  },
})
image.disable()

require('render-markdown').setup()

