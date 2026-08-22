-- ~/.config/nvim/lua/plugins/ui.lua
return {
  -- 1. TOP BAR: Bufferline (Transparent base canvas)
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        always_show_bufferline = true,
        separator_style = "thin",
      },
      highlights = {
        fill = { bg = "NONE" },
        background = { bg = "NONE" },
        buffer_visible = { bg = "NONE" },
        separator = { bg = "NONE" },
        separator_visible = { bg = "NONE" },
        separator_selected = { bg = "NONE" },
      },
    },
  },

  -- 2. BOTTOM BAR: Lualine (Transparent center canvas across all modes)
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- Load Tokyo Night Moon's palette table
      local tokyonight = require("lualine.themes.tokyonight-moon")

      -- Clear background for the middle bar (section C) and inactive states
      for mode_name, mode_table in pairs(tokyonight) do
        if type(mode_table) == "table" then
          if mode_table.c then
            mode_table.c.bg = "NONE"
          end
          if mode_name == "inactive" then
            if mode_table.a then
              mode_table.a.bg = "NONE"
            end
            if mode_table.b then
              mode_table.b.bg = "NONE"
            end
          end
        end
      end

      opts.options = opts.options or {}
      opts.options.theme = tokyonight
    end,
  },
}
