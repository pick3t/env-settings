-- Quick open main config
vim.api.nvim_create_user_command("Config", function()
  vim.cmd.edit(vim.fn.stdpath("config") .. "/init.lua")
end, { desc = "Open Neovim init.lua" })

-- Collect(cmd): redirect any Ex command output into a scratch buffer
vim.api.nvim_create_user_command("Collect", function(opts)
  local output = vim.fn.execute(opts.args)
  vim.cmd("new")
  local buf = vim.api.nvim_get_current_buf()
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].buflisted = false
  vim.bo[buf].swapfile = false
  vim.wo.wrap = false
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(output, "\n"))
  vim.bo[buf].modifiable = false
end, { nargs = "+", complete = "command", desc = "Capture command output into scratch buffer" })

-- CopyMatches: copy all matches of the last search pattern to clipboard (or register)
vim.api.nvim_create_user_command("CopyMatches", function(opts)
  local pattern = vim.fn.getreg("/")
  if pattern == "" then
    vim.notify("No search pattern", vim.log.levels.WARN)
    return
  end

  local hits = {}
  for lnum = opts.line1, opts.line2 do
    local txt = vim.fn.getline(lnum)
    local idx = vim.fn.match(txt, pattern)
    while idx >= 0 do
      local end_idx = vim.fn.matchend(txt, pattern, idx)
      if end_idx > idx then
        table.insert(hits, string.sub(txt, idx + 1, end_idx))
      else
        end_idx = end_idx + 1
      end
      if string.sub(pattern, 1, 1) == "^" then
        break
      end
      idx = vim.fn.match(txt, pattern, end_idx)
    end
  end

  if #hits > 0 then
    local reg = (opts.reg ~= "" and opts.reg) or "+"
    vim.fn.setreg(reg, table.concat(hits, "\n") .. "\n")
    vim.notify(string.format("Copied %d matches to register '%s'", #hits, reg))
  else
    vim.notify("No hits", vim.log.levels.INFO)
  end
end, { range = "%", register = true, desc = "Copy last search matches to clipboard/register" })
