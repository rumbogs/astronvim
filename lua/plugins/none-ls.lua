-- Customize None-ls sources

---@type LazySpec
return {
  "nvimtools/none-ls.nvim",
  opts = function(_, opts)
    local nls = require "null-ls"
    local h = require "null-ls.helpers"

    -- Ensure sources table exists
    opts.sources = opts.sources or {}

    -- Add/Override prettierd with local preference
    -- table.insert(
    --   opts.sources,
    --   nls.builtins.formatting.prettierd.with {
    --     -- This tells none-ls to look for node_modules/.bin/prettierd
    --     -- or node_modules/.bin/prettier first
    --     prefer_local = "node_modules/.bin",
    --   }
    -- )

    -- Custom oxfmt formatter source
    table.insert(
      opts.sources,
      h.make_builtin {
        name = "oxfmt",
        meta = {
          url = "https://github.com/oxc-project/oxc",
          description = "A JavaScript formatter built on the Oxc parser",
        },
        method = nls.methods.FORMATTING,
        filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact", "json", "yaml" },
        generator_opts = {
          command = vim.fn.expand("~/.local/share/nvim/mason/bin/oxfmt"),
          args = { "--stdin-filepath", "$FILENAME" },
          to_stdin = true,
        },
        factory = h.formatter_factory,
      }
    )

    return opts
  end,
}
