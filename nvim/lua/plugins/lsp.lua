return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    opts = {
      ui = { border = "rounded" },
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",
    version = "^2",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      -- clangd 19.1.2 is already installed at /usr/local/bin/clangd and enabled directly below
      ensure_installed = {
        "lua_ls",
        "basedpyright",
        "ruff",
        "vtsls",
        "rust_analyzer",
        "bashls",
      },
      automatic_enable = true,
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        "clang-format",
        "stylua",
        "prettier",
        "shfmt",
        "shellcheck",
      },
      run_on_start = true,
    },
  },
  {
    "p00f/clangd_extensions.nvim",
    ft = { "c", "cpp", "objc", "objcpp" },
    opts = {
      inlay_hints = { inline = false },
    },
    keys = {
      { "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<CR>", desc = "C/C++ switch source/header", ft = { "c", "cpp" } },
      { "<leader>cA", "<cmd>ClangdAST<CR>", desc = "C/C++ view AST", ft = { "c", "cpp" } },
      { "<leader>cm", "<cmd>ClangdMemoryUsage<CR>", desc = "C/C++ memory usage", ft = { "c", "cpp" } },
    },
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "saghen/blink.cmp",
      "mason-org/mason-lspconfig.nvim",
    },
    config = function()
      -- Diagnostics UI
      vim.diagnostic.config({
        virtual_text = { prefix = "●", spacing = 2 },
        severity_sort = true,
        float = { border = "rounded", source = "if_many" },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.HINT] = " ",
            [vim.diagnostic.severity.INFO] = " ",
          },
        },
      })

      -- Global capabilities from blink.cmp
      local capabilities = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      -- C/C++ (uses your system /usr/local/bin/clangd 19.1.2)
      vim.lsp.config("clangd", {
        cmd = {
          "clangd",
          "--background-index",
          "--clang-tidy",
          "--header-insertion=iwyu",
          "--completion-style=detailed",
          "--fallback-style=llvm",
        },
      })
      vim.lsp.enable("clangd")

      -- Lua (aware of Neovim runtime APIs)
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            workspace = {
              checkThirdParty = false,
              library = { vim.env.VIMRUNTIME },
            },
            telemetry = { enable = false },
          },
        },
      })

      -- Python (basedpyright for types + ruff for lint/format)
      vim.lsp.config("basedpyright", {
        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = "standard",
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
            },
          },
        },
      })

      -- Shell (bash / sh / zsh)
      vim.lsp.config("bashls", {
        filetypes = { "sh", "bash", "zsh" },
      })

      -- Buffer-local LSP keymaps on attach (keeps your familiar gd/gy/gi/gr/K/<leader>rn)
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
        callback = function(ev)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
          end

          map("n", "gd", function() Snacks.picker.lsp_definitions() end, "Go to definition")
          map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
          map("n", "gy", function() Snacks.picker.lsp_type_definitions() end, "Go to type definition")
          map("n", "gi", function() Snacks.picker.lsp_implementations() end, "Go to implementation")
          map("n", "gr", function() Snacks.picker.lsp_references() end, "Go to references")
          map("n", "K", vim.lsp.buf.hover, "Hover documentation")
          map("n", "gK", vim.lsp.buf.signature_help, "Signature help")

          map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("n", "<leader>qf", vim.lsp.buf.code_action, "Quickfix / Code action")
          map("n", "<leader>cs", function() Snacks.picker.lsp_symbols() end, "Document symbols")
          map("n", "<leader>uh", function()
            local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
            vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
          end, "Toggle inlay hints")

          -- Keep your old [g / ]g diagnostic jump muscle memory alongside native [d / ]d
          map("n", "[g", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Prev diagnostic")
          map("n", "]g", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next diagnostic")
          map("n", "<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
        end,
      })
    end,
  },
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {},
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics (workspace)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Diagnostics (buffer)" },
      { "<leader>co", "<cmd>Trouble symbols toggle focus=false<CR>", desc = "Symbols outline" },
      { "<leader>xL", "<cmd>Trouble loclist toggle<CR>", desc = "Location list" },
      { "<leader>xQ", "<cmd>Trouble qflist toggle<CR>", desc = "Quickfix list" },
    },
  },
}
