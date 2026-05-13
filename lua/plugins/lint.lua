return {
  "mfussenegger/nvim-lint",
  config = function()
    local oxlint = require("lint").linters.oxlint
    oxlint.cmd = vim.fn.expand "~/.local/share/nvim/mason/bin/oxlint"

    require("lint").linters_by_ft = {
      typescript = { "oxlint" },
      typescriptreact = { "oxlint" },
      javascript = { "oxlint" },
      javascriptreact = { "oxlint" },
    }

    vim.api.nvim_create_autocmd({ "BufWritePost" }, {
      callback = function()
        require("lint").try_lint()
      end,
    })
  end,
}
