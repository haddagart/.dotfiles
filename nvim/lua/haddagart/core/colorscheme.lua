-- Detect macOS system appearance and set background accordingly
local function get_system_appearance()
  local handle = io.popen("defaults read -g AppleInterfaceStyle 2>/dev/null")
  if handle then
    local result = handle:read("*a")
    handle:close()
    return result:match("Dark") and "dark" or "light"
  end
  return "dark"
end

vim.o.background = get_system_appearance()
