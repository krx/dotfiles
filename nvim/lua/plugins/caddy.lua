return {
  -- Syntax highlighting via Tree-sitter
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "caddy" },
    },
  },

  -- Auto-formatting on save using the Caddy binary
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        caddy = { "caddy", "retab" },
      },
      formatters = {
        caddy = {
          command = "caddy",
          args = { "fmt", "-" },
          stdin = true,
        },
        retab = {
          format = function(self, ctx, lines, callback)
            -- Pass the formatted lines through unmodified first,
            -- then schedule :retab on the buffer once conform writes them
            vim.schedule(function()
              if vim.api.nvim_buf_is_valid(ctx.buf) and vim.bo[ctx.buf].expandtab then
                vim.api.nvim_buf_call(ctx.buf, function()
                  vim.cmd("silent! retab")
                end)
              end
            end)
            callback(nil, lines)
          end,
        },
      },
    },
  },
  -- Register the custom Caddy Language Server
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        caddy_ls = {
          mason = false,
          cmd = { "/root/go/bin/caddy-language-server" },
          filetypes = { "caddy" },
          root_markers = { "Caddyfile", ".git" },
        },
      },
    },
  },
}
