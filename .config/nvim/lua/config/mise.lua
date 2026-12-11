local M = {}

---Get install path of a tool
---@param tool string
---@return string|nil
function M.where(tool)
  local res = vim.system({ 'mise', 'where', tool }, { text = true }):wait()
  if res.code ~= 0 then
    return nil
  end
  return vim.trim(res.stdout)
end

return M
