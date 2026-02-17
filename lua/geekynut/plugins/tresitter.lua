return {
  "nvim-treesitter/nvim-treesitter",
  event = { "BufReadPre", "BufNewFile" },
  build = ":TSUpdate",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  config = function()
    -- Invece di richiedere configs separatamente, usiamo il pcall per evitare crash
    -- e carichiamo direttamente il setup dal modulo principale se necessario.
    local status_ok, treesitter = pcall(require, "nvim-treesitter.configs")
    if not status_ok then
        return
    end

    treesitter.setup({
      highlight = {
        enable = true,
      },
      indent = { enable = true },
      autotag = {
        enable = true,
      },
      ensure_installed = {
        "json", "javascript", "typescript", "tsx", "yaml", "html",
        "css", "prisma", "markdown", "markdown_inline", "svelte",
        "graphql", "bash", "lua", "vim", "dockerfile",
        "gitignore", "query", "vimdoc", "c",
      },
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "<C-space>",
          node_incremental = "<C-space>",
          scope_incremental = false,
          node_decremental = "<bs>",
        },
      },
    })
  end,
}
