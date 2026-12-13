-- Ported from craftzdog/dotfiles (nvim/lua/craftzdog/utils/lazygit.lua), with
-- the edit command rewritten from fish to POSIX sh.
local M = {}

-- Window lazygit was launched from. Files opened from lazygit with `e` open
-- here instead of in a new tab.
local origin_win = nil

function M.open()
  origin_win = vim.api.nvim_get_current_win()
  Snacks.lazygit()
end

-- Called from inside lazygit through `nvim --remote-send` before the file opens.
-- Does nothing if the window was closed while lazygit was open.
function M.focus_origin()
  if origin_win and vim.api.nvim_win_is_valid(origin_win) then
    pcall(vim.api.nvim_set_current_win, origin_win)
  end
end

-- $NVIM is the RPC socket of the neovim instance that launched lazygit
local nvim_server = 'nvim --server "$NVIM"'

local focus_launch_pane = nvim_server
  .. [[ --remote-send '<Cmd>lua require("custom.utils.lazygit").focus_origin()<CR>']]

-- Builds lazygit's `os.edit` or `os.editAtLine` command. lazygit fills in
-- `{{filename}}` (shell-quoted) and `{{line}}`.
---@param opts? { at_line?: boolean }
---@return string
function M.edit_command(opts)
  local at_line = opts and opts.at_line

  -- lazygit was launched outside neovim
  local outside_neovim = at_line and "nvim +{{line}} -- {{filename}}" or "nvim -- {{filename}}"

  -- Inside neovim: quit lazygit, focus the launch window, open the file there
  local inside_neovim = {
    nvim_server .. ' --remote-send "q"',
    focus_launch_pane,
    nvim_server .. " --remote {{filename}}",
  }
  if at_line then
    inside_neovim[#inside_neovim + 1] = nvim_server .. ' --remote-send ":{{line}}<CR>"'
  end

  return ('if [ -z "$NVIM" ]; then %s; else %s; fi'):format(
    outside_neovim,
    table.concat(inside_neovim, "; ")
  )
end

return M
