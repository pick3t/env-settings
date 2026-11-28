return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
      bigfile = { enabled = true },
      bufdelete = { enabled = true },
      dashboard = {
        enabled = true,
        preset = {
          keys = {
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
            { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
            { icon = " ", key = "g", desc = "Find Text (rg)", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
            { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
            { icon = "󰒲 ", key = "L", desc = "Lazy Plugins", action = ":Lazy" },
            { icon = " ", key = "l", desc = "LeetCode", action = ":Leet" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
      },
      explorer = {
        enabled = true,
        replace_netrw = true,
      },
      gitbrowse = { enabled = true },
      indent = { enabled = true },
      input = { enabled = true },
      lazygit = { enabled = true },
      notifier = {
        enabled = true,
        timeout = 3000,
      },
      picker = {
        enabled = true,
        sources = {
          buffers = {
            win = {
              input = {
                keys = {
                  ["<c-d>"] = { "bufdelete", mode = { "n", "i" } },
                },
              },
              list = {
                keys = {
                  ["dd"] = "bufdelete",
                },
              },
            },
          },
          explorer = {
            layout = {
              layout = {
                position = "left",
                width = 34,
              },
            },
          },
        },
      },
      quickfile = { enabled = true },
      scope = { enabled = true },
      terminal = { enabled = true },
      words = { enabled = true },
    },
    keys = {
      -- Files & search (preserving your familiar shortcuts + unified <leader>f group)
      { "<C-p>", function() Snacks.picker.files() end, desc = "Find files" },
      { "<leader>ff", function() Snacks.picker.files() end, desc = "Find files" },
      { "<leader>fg", function() Snacks.picker.grep() end, desc = "Live grep (supports -- rg args)" },
      { "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Grep word under cursor", mode = { "n", "x" } },
      { "<leader>fv", function() Snacks.picker.grep_word() end, desc = "Grep visual selection", mode = "x" },
      { "<A-f>", function() Snacks.picker.grep_word() end, desc = "Grep visual selection", mode = "x" },
      { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers (dd to delete)" },
      { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent files" },
      { "<leader>fh", function() Snacks.picker.help() end, desc = "Help tags" },
      { "<leader>th", function() Snacks.picker.search_history() end, desc = "Search history" },
      { "<leader>fk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
      { "<leader>fc", function() Snacks.picker.commands() end, desc = "Commands" },
      { "<leader>fs", function() Snacks.picker.lsp_workspace_symbols() end, desc = "Workspace symbols" },
      { "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics (picker)" },
      { "<leader>fR", function() Snacks.picker.resume() end, desc = "Resume last picker" },

      -- Explorer (replaces nvim-tree; keeps your <leader>ntt + shorter <leader>e)
      { "<leader>e", function() Snacks.explorer() end, desc = "Toggle file explorer" },
      { "<leader>ntt", function() Snacks.explorer.reveal() end, desc = "Reveal current file in explorer" },

      -- Buffer, Git, Terminal, UI utilities
      { "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete buffer (keep layout)" },
      { "<leader>gg", function() Snacks.lazygit() end, desc = "LazyGit" },
      { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Open in Git browser", mode = { "n", "v" } },
      { "<leader>un", function() Snacks.notifier.show_history() end, desc = "Notification history" },
      { "<leader>uC", function() Snacks.picker.colorschemes() end, desc = "Switch colorscheme" },
      { "<C-/>", function() Snacks.terminal() end, desc = "Toggle terminal", mode = { "n", "t" } },
      { "<C-_>", function() Snacks.terminal() end, desc = "Toggle terminal", mode = { "n", "t" } },

      -- Jump between LSP/word references (replaces CoC CursorHold highlight)
      { "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next reference", mode = { "n", "t" } },
      { "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev reference", mode = { "n", "t" } },
    },
  },
}
