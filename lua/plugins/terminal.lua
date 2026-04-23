return {
  "akinsho/toggleterm.nvim",
  opts = {
    direction = "float",
    float_opts = {
      border = "rounded",
      width = math.floor(vim.o.columns * 0.85),
      height = math.floor(vim.o.lines * 0.8),
      winblend = 10,
    },
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)

    local Terminal = require("toggleterm.terminal").Terminal

    local claude = Terminal:new({
      cmd = "claude",
      hidden = true,
      direction = "float",
      display_name = "Claude Code",
      on_open = function(term)
        vim.cmd("setlocal nonumber norelativenumber signcolumn=no")
        vim.keymap.set("it", "<Esc>", "<C-\\><C-n>", { buffer = term.bufnr })
      end,
    })

    vim.keymap.set("n", "<leader>cc", function()
      claude:toggle()
    end, { desc = "Toggle Claude Code" })
  end,
}
