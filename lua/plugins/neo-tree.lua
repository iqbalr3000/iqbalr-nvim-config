return {
  "nvim-neo-tree/neo-tree.nvim",
  cmd = "Neotree",
  dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim" },
  keys = {
    { "<leader>ge", "<cmd>Neotree git_status toggle<cr>", desc = "Git Explorer (changed files)" },
  },
  opts = {
    filesystem = {
      hijack_netrw_behavior = "disabled",
    },
  },
}
