local augroup = function(name)
  return vim.api.nvim_create_augroup("user_" .. name, { clear = true })
end

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup("highlight_yank"),
  callback = function()
    vim.hl.on_yank({ timeout = 200 })
  end,
})

-- Syntax folding for xml/json
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("syntax_fold"),
  pattern = { "xml", "json" },
  callback = function()
    vim.opt_local.foldmethod = "syntax"
  end,
})

-- Native Neovim 0.12 Treesitter highlighting & folding
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("treesitter_start"),
  callback = function(ev)
    local ok = pcall(vim.treesitter.start, ev.buf)
    if ok then
      local ft = vim.bo[ev.buf].filetype
      local ts_fold_fts = {
        c = true,
        cpp = true,
        python = true,
        rust = true,
        typescript = true,
        typescriptreact = true,
        javascript = true,
        javascriptreact = true,
        lua = true,
        bash = true,
        sh = true,
      }
      if ts_fold_fts[ft] then
        vim.wo[0][0].foldmethod = "expr"
        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      end
    end
  end,
})

-- Apply your custom C++ Treesitter highlight links only when gruvbox-material is active
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup("gruvbox_cpp_hl"),
  pattern = "gruvbox-material",
  callback = function()
    vim.api.nvim_set_hl(0, "@keyword.cpp", { link = "RedItalic" })
    vim.api.nvim_set_hl(0, "@keyword.type.cpp", { link = "RedItalic" })
    vim.api.nvim_set_hl(0, "@keyword.modifier.cpp", { link = "RedItalic" })
    vim.api.nvim_set_hl(0, "@keyword.conditional.cpp", { link = "RedItalic" })
    vim.api.nvim_set_hl(0, "@module.cpp", { link = "Yellow" })
    vim.api.nvim_set_hl(0, "@type.cpp", { link = "Yellow" })
    vim.api.nvim_set_hl(0, "@type.builtin.cpp", { link = "Yellow" })
  end,
})
