return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  dependencies = {
    {
      "windwp/nvim-ts-autotag",
      opts = {},
    },
  },
  config = function()
    local treesitter = require("nvim-treesitter")
    local languages = {
      "c",
      "cpp",
      "json",
      "graphql",
      "ron",
      "javascript",
      "typescript",
      "tsx",
      "yaml",
      "html",
      "css",
      "markdown",
      "markdown_inline",
      "svelte",
      "bash",
      "lua",
      "python",
      "sql",
      "rust",
      "nix",
    }

    treesitter.setup()

    vim.api.nvim_create_autocmd("FileType", {
      pattern = languages,
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
