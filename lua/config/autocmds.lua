-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
-----
-- Auto-activate Python venv when opening terminal
vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "term://*toggleterm#*",
  callback = function()
    local venv = nil

    -- Search for virtual environment directories in project root
    for _, name in ipairs({ "venv", ".venv", "env", ".env" }) do
      local path = vim.fn.getcwd() .. "/" .. name
      if vim.fn.isdirectory(path) == 1 then
        venv = path
        break
      end
    end

    if venv then
      -- Activate virtual environment automatically
      local activate = venv .. "/bin/activate"
      if vim.fn.filereadable(activate) == 1 then
        -- Send command to the terminal buffer
        vim.fn.chansend(vim.b.terminal_job_id, "source " .. activate .. "\n")
      end
    end
  end,
})
-------------------------------------------------------------------------------
