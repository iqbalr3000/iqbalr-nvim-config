return {
  "lewis6991/gitsigns.nvim",
  opts = function()
    Snacks.toggle({
      name = "Git Review Highlights",
      get = function()
        return require("gitsigns.config").config.linehl
      end,
      set = function(state)
        local gitsigns = require("gitsigns")

        gitsigns.toggle_linehl(state)
        gitsigns.toggle_word_diff(state)
      end,
    }):map("<leader>gv")
  end,
}
