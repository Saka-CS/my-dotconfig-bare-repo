--- Case-insensitive, natural ("file2" before "file10") sort key.
--- Numbers are zero-padded so they compare correctly as strings.
---@param path string
---@return string
local function natural(path)
  return (path:lower():gsub("(%d+)", function(n)
    return string.format("%010d", tonumber(n))
  end))
end

return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    sort_function = function(a, b)
      if a.type ~= b.type then
        return a.type < b.type
      end
      return natural(a.path) < natural(b.path)
    end,
    filesystem = {
      filtered_items = {
        visible = true,
        hide_dotfiles = false,
        hide_gitignored = false,
      },
    },
  },
}
