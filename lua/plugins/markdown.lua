local markdownlint_config_names = {
  ".markdownlint-cli2.jsonc",
  ".markdownlint-cli2.yaml",
  ".markdownlint-cli2.cjs",
  ".markdownlint-cli2.mjs",
  ".markdownlint.jsonc",
  ".markdownlint.json",
  ".markdownlint.yaml",
  ".markdownlint.yml",
  ".markdownlint.cjs",
  ".markdownlint.mjs",
}

local function find_markdownlint_config(filename)
  return vim.fs.find(markdownlint_config_names, { path = vim.fs.dirname(filename), upward = true })[1]
end

return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    enabled = false,
  },
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          condition = function(ctx)
            return find_markdownlint_config(ctx.filename) ~= nil
          end,
          args = {
            "--config",
            function()
              return find_markdownlint_config(vim.api.nvim_buf_get_name(0))
            end,
            "-",
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        ["markdownlint-cli2"] = {
          prepend_args = function(_, ctx)
            return { "--config", find_markdownlint_config(ctx.filename) }
          end,
        },
      },
    },
  },
}
