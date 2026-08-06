{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = false;
    viAlias = true;
    vimAlias = true;
    withRuby = false;
    withPython3 = false;

    # 1. Install Plugins
    plugins = with pkgs.vimPlugins; [
      # -- Syntax & Colors --
      nvim-treesitter.withAllGrammars
      tokyonight-nvim          # 🎨 The Colorscheme (Fixes white text)

      # -- Utilities --
      nvim-autopairs           # Auto-close brackets () [] {}
      telescope-nvim
      lualine-nvim

      # -- Autocompletion (CMP) --
      nvim-cmp                 # The completion engine
      cmp-nvim-lsp             # Source: LSP
      cmp-buffer               # Source: Text in buffer
      cmp-path                 # Source: File system paths
      cmp-cmdline              # Source: Command line
      luasnip                  # Snippet Engine (Required for CMP)
      cmp_luasnip              # Snippet Source

      # -- LSP Config --
      nvim-lspconfig           # Helps connect to LSPs
    ];

    # 2. Lua Configuration
    initLua = ''
      local orig_notify = vim.notify
      vim.notify = function(msg, level, opts)
        if msg and msg:find("require%('lspconfig'%)") and msg:find("deprecated") then
          return
        end
        orig_notify(msg, level, opts)
      end
      ---------------------------------------------------------
      -- 1. VISUALS & COLORS (The Fix)
      ---------------------------------------------------------
      vim.opt.termguicolors = true
      vim.cmd.colorscheme "tokyonight-night" -- Set the colorscheme!

      ---------------------------------------------------------
      -- 2. BASIC SETTINGS
      ---------------------------------------------------------
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.scrolloff = 8
      vim.opt.tabstop = 4
      vim.opt.shiftwidth = 4
      vim.opt.expandtab = true
      vim.opt.clipboard = "unnamedplus"

      ---------------------------------------------------------
      -- 3. KEYBINDINGS
      ---------------------------------------------------------
      vim.g.mapleader = " "
      vim.keymap.set('n', '<leader>w', '<cmd>write<cr>')
      vim.keymap.set('n', '<leader>q', '<cmd>quit<cr>')
      vim.keymap.set('n', '<leader>f', '<cmd>Telescope find_files<cr>')
      vim.keymap.set('n', '<leader>g', '<cmd>Telescope live_grep<cr>')

      -- LSP Keybinds (Only work when attached)
      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          -- Hover documentation (K)
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, { buffer = args.buf })
          -- Go to definition (gd)
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = args.buf })
          -- Code Action (<leader>ca)
          vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { buffer = args.buf })
        end,
      })

      ---------------------------------------------------------
      -- 4. PLUGIN SETUP
      ---------------------------------------------------------
      require("nvim-autopairs").setup {}

      require('nvim-treesitter.configs').setup {
        highlight = { enable = true },
      }

      require('lualine').setup { options = { theme = 'tokyonight' } }

      ---------------------------------------------------------
      -- 5. AUTOCOMPLETION (CMP) SETUP
      ---------------------------------------------------------
      local cmp = require('cmp')
      local luasnip = require('luasnip')

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<C-e>'] = cmp.mapping.abort(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Enter to confirm
          ['<Tab>'] = cmp.mapping.select_next_item(),        -- Tab to go down
          ['<S-Tab>'] = cmp.mapping.select_prev_item(),      -- Shift+Tab to go up
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' }, -- Get completions from LSP
          { name = 'luasnip' },
        }, {
          { name = 'buffer' },   -- Get completions from text in file
        })
      })

      ---------------------------------------------------------
      -- 6. LANGUAGE SERVER (LSP) CONNECTORS
      ---------------------------------------------------------
      local capabilities = require('cmp_nvim_lsp').default_capabilities()
      local lspconfig = require('lspconfig')

      -- Rust
      lspconfig.rust_analyzer.setup { capabilities = capabilities }

      -- C / C++
      lspconfig.clangd.setup { capabilities = capabilities }

      -- C#
      lspconfig.omnisharp.setup {
          capabilities = capabilities,
          cmd = { "OmniSharp" } -- Assumes omnisharp-roslyn is in PATH
      }

      -- Bash / Shell
      lspconfig.bashls.setup { capabilities = capabilities }

      -- Nix
      lspconfig.nixd.setup { capabilities = capabilities }

      ---------------------------------------------------------
      -- 7. NEOVIDE CONFIG
      ---------------------------------------------------------
      if vim.g.neovide then
        vim.o.guifont = "Cascadia Code:h11"
        vim.g.neovide_opacity = 0.9
        vim.g.neovide_cursor_vfx_mode = "railgun"
        vim.g.neovide_scroll_animation_length = 0.3
        vim.g.neovide_hide_mouse_when_typing = true
      end
    '';
  };
}
