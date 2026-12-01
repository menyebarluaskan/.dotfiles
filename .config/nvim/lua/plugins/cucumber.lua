return {
  -- 1. Syntax highlighting & indentation for .feature files
  {
    "tpope/vim-cucumber",
    ft = "cucumber",
  },

  -- 2. Automatically install cucumber-language-server via Mason
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "cucumber-language-server",
      },
    },
  },

  -- 3. Configure Cucumber LSP to link .feature files with Java glue code
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        cucumber_language_server = {
          filetypes = { "cucumber" },
          settings = {
            cucumber = {
              -- Adjust these globs to match your Maven/Gradle project layout
              features = { "src/test/resources/**/*.feature" },
              glue = { "src/test/java/**/*.java" },
            },
          },
        },
      },
    },
  },
}
