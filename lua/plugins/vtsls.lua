return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      vtsls = {
        on_init = function(client)
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end,
      },
    },
  },
}
