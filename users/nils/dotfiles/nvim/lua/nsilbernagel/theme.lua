-- This script detects the system theme by a tmp file called /tmp/.system_theme, which is created by
-- os-theme-detector.

local M = {}

---@enum (key) Mode
local theme = {
  light = "github_light_default",
  dark = "github_dark_dimmed",
}

---@param callback fun(mode: Mode)
local detect = function(callback)
  vim.system(
    {
      "cat",
      "/tmp/.system_theme",
    },
    { text = true },
    ---@param obj vim.SystemCompleted
    vim.schedule_wrap(function(obj)
      callback(vim.trim(obj.stdout))
    end)
  )
end

M.update = function()
  detect(function(mode)
    vim.api.nvim_cmd({
      cmd = "colorscheme",
      args = { theme[mode] },
    }, {})
  end)
end

return M
