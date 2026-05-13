-- AstroLSP allows you to customize the features in AstroNvim's LSP configuration engine
-- Configuration documentation can be found with `:h astrolsp`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@param opts AstroLSPOpts
  opts = function(plugin, opts)
    opts.defaults = {
      hover = { border = "rounded", silent = true, width = 80 },
      signature_help = { border = "rounded", silent = true, width = 80 },
    }
    opts.formatting = {
      -- 1. Disable specific LSPs from ever formatting
      disabled = {
        "vtsls",
        "typescript-language-server",
        "tsserver", -- Old name for TS server
        "lua_ls",
      },
      -- 2. Force a filter so ONLY null-ls can format
      filter = function(client)
        -- This is a 'fail-safe'. It says: if null-ls is available,
        -- use ONLY that. If not, don't format at all.
        return client.name == "null-ls"
      end,
      format_on_save = {
        enabled = true,
      },
    }
    opts.on_attach = function(client, bufnr)
      -- Target both possible TS servers used by community packs
      if client.name == "vtsls" or client.name == "tsserver" then
        client.server_capabilities.inlayHintProvider = false
      end
    end


  end,
}
