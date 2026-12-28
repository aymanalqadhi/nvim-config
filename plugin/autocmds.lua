-- Keep the cursor guides out of terminals, prompts and floating windows.
void.event.on(
  { "InsertLeave", "WinEnter", "InsertEnter", "WinLeave", "BufWinEnter", "TermOpen" },
  function(args)
    if
      args.buf ~= vim.api.nvim_get_current_buf() or vim.api.nvim_win_get_config(0).relative ~= ""
    then
      return
    end
    local active = vim.bo.buftype == "" and args.event ~= "InsertEnter" and args.event ~= "WinLeave"
    vim.wo[0][0].cursorline = active
    vim.wo[0][0].cursorcolumn = active
  end,
  { group = "global:cursor" }
)

-- watch files for external changes
void.event.on({ "FocusGained", "TermClose", "TermLeave" }, function()
  if vim.fn.getcmdwintype() == "" then
    vim.cmd.checktime()
  end
end, { group = "global:checktime" })

-- close some filetypes with <q>
void.event.on("FileType", function(args)
  vim.bo[args.buf].buflisted = false
  vim.keymap.set("n", "q", "<cmd>bdelete<cr>", { buffer = args.buf, desc = "buf: close" })
end, {
  group = "global:quickq",
  pattern = {
    "man",
    "help",
    "lspinfo",
    "notify",
    "qf",
    "startuptime",
    "checkhealth",
    "dbout",
    "gitsigns.blame",
  },
})

-- create parent directories of a file (if they do not exist) before writing
void.event.on("BufWritePre", function(args)
  if vim.bo[args.buf].buftype ~= "" or args.match:match("^%a[%w+.-]*://") then
    return
  end
  local dir = vim.fs.dirname(args.match)
  if dir and not vim.uv.fs_stat(dir) then
    vim.fn.mkdir(dir, "p")
  end
end, { group = "global:auto_create_dir" })

-- restore last editing position
void.event.on("BufReadPost", function(args)
  if args.buf ~= vim.api.nvim_get_current_buf() or vim.bo.filetype == "gitcommit" then
    return
  end

  local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
  if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
    vim.api.nvim_win_set_cursor(0, mark)
    vim.cmd.normal({ "zvzz", bang = true })
  end
end, { group = "global:restore_cursor_position" })
