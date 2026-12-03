return {
  "folke/tokyonight.nvim",
  opts = {
    transparent = true,
    styles = {
      keywords = { italic = false },
      sidebars = "transparent",
      floats = "transparent",
    },
    on_colors = function(colors)
      local util = require("tokyonight.util")

      colors.diff.add = util.blend_bg(colors.green2, 0.4)
      colors.diff.delete = util.blend_bg(colors.red1, 0.4)
      colors.diff.change = util.blend_bg(colors.blue7, 0.4)
      colors.diff.text = util.blend_bg(colors.blue1, 0.4)
    end,
    on_highlights = function(highlights, colors)
      local util = require("tokyonight.util")

      highlights.SnacksIndentScope = { fg = colors.fg_gutter }
      highlights.LazygitNormal = { bg = colors.bg }
      highlights.GitSignsAddLnInline = { bg = util.blend_bg(colors.green2, 0.7) }
      highlights.GitSignsChangeLnInline = { bg = colors.diff.text }
      highlights.GitSignsDeleteLnInline = { bg = util.blend_bg(colors.red1, 0.7) }
    end,
  },
}
