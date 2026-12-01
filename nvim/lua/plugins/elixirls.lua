return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        elixirls = {
          on_attach = function(client, _bufnr)
            client.server_capabilities.completionProvider = false
            client.server_capabilities.definitionProvider = false
            client.server_capabilities.hoverProvider = false
            client.server_capabilities.referencesProvider = false
          end,
        },
      },
    },
  },
}
