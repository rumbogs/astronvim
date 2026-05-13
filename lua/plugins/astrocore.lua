-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    autocmds = {
      -- first key is the `augroup` (:h augroup)
      -- eslintfile = {
      --   -- list of auto commands to set
      --   {
      --     -- events to trigger
      --     event = { "BufWritePost" },
      --     -- the rest of the autocmd options (:h nvim_create_autocmd)
      --     desc = "Eslint_d",
      --     callback = function() require("lint").try_lint() end,
      --   },
      -- },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- second key is the lefthand side of the map

        -- navigate buffer tabs
        ["L"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["H"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
      },
    },
    diagnostics = {
      virtual_text = false,
      virtual_lines = false,
      float = {
        width = 60,
        border = "rounded",
      },
    },
    options = {
      opt = {
        relativenumber = false, -- sets vim.opt.relativenumber
      },
    },
  },
}
