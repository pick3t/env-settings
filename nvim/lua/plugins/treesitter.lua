return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      ts.setup({})

      -- Keep your custom C++ function-only fold query
      vim.treesitter.query.set("cpp", "folds", [[
        [
          (function_definition)
        ] @fold
      ]])

      -- Auto-install missing parsers for your language stack
      local wanted = {
        "c",
        "cpp",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "python",
        "typescript",
        "tsx",
        "javascript",
        "rust",
        "bash",
        "json",
        "xml",
        "html",
        "markdown",
        "markdown_inline",
        "yaml",
        "toml",
      }
      local ok, installed = pcall(function()
        return require("nvim-treesitter.config").get_installed()
      end)
      if ok and type(installed) == "table" then
        local missing = vim.tbl_filter(function(lang)
          return not vim.tbl_contains(installed, lang)
        end, wanted)
        if #missing > 0 then
          ts.install(missing)
        end
      end
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
      require("nvim-treesitter-textobjects").setup({
        select = {
          lookahead = true,
          include_surrounding_whitespace = false,
        },
      })

      local select = require("nvim-treesitter-textobjects.select")
      local maps = {
        ["af"] = { "@function.outer", "Outer function" },
        ["if"] = { "@function.inner", "Inner function" },
        ["ac"] = { "@class.outer", "Outer class" },
        ["ic"] = { "@class.inner", "Inner class" },
        ["aa"] = { "@parameter.outer", "Outer argument" },
        ["ia"] = { "@parameter.inner", "Inner argument" },
      }
      for lhs, spec in pairs(maps) do
        vim.keymap.set({ "x", "o" }, lhs, function()
          select.select_textobject(spec[1], "textobjects")
        end, { desc = "Select " .. spec[2] })
      end
    end,
  },
}
