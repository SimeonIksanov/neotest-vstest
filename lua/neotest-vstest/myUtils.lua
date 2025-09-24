local M = {}
local is_win = function()
  return vim.uv.os_uname().sysname == "Windows_NT"
end

M.convert_path = function(path)
  if not is_win() then
    return path
  end

  if type(path) == "string" then
    local x = string.gsub(path, "/", "\\")
    return x
  end

  if type(path) == "table" then
    local out = {}
    for i, value in ipairs(path) do
      local x = string.gsub(value, "/", "\\")
      table.insert(out, x)
    end
    return out
  end
end

-- print(vim.inspect(convert_path({ "c:/users/simeon/tmp/", "c:/users/simeon/tmp2/" })))
return M
