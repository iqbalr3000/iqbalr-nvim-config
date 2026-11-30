return {
  "esmuellert/codediff.nvim",
  cmd = "CodeDiff",
  keys = {
    { "<leader>gv", "<cmd>CodeDiff<cr>", desc = "Review Changes (CodeDiff)" },
    { "<leader>gH", "<cmd>CodeDiff history %<cr>", desc = "File History (CodeDiff)" },
    { "<leader>gR", "<cmd>CodeDiff history<cr>", desc = "Repo History (CodeDiff)" },
  },
  opts = {},
}
