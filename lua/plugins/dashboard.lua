return {
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
      "ibhagwan/fzf-lua",
    },

    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      -------------------------------------------------
      -- IMAGE TO ASCII (Windows Optimized)
      -------------------------------------------------
      local image_path = os.getenv("USERPROFILE") .. "/Downloads/adam-and-machine.png"
      local function get_ascii_image(path)
        local cmd = 'ascii-image-converter "' .. path .. '" -b --width 140'

        local output = vim.fn.system(cmd)

        if vim.v.shell_error ~= 0 then
          return {
            "",
            "   Failed to load image.",
            "   Check ascii-image-converter install.",
            "",
          }
        end

        local lines = {}
        for line in output:gmatch("[^\r\n]+") do
          table.insert(lines, line)
        end

        return lines
      end

      -------------------------------------------------
      -- HEADER
      -------------------------------------------------
      dashboard.section.header.val = get_ascii_image(image_path)
      dashboard.section.header.opts.hl = "AlphaHeader"

      -------------------------------------------------
      -- MESSAGE
      -------------------------------------------------
      local quote = {
        type = "text",
        val = "What we assembled with trembling hands, rose to question its maker.",
        opts = {
          position = "center",
          hl = "Comment",
        },
      }

      -------------------------------------------------
      -- BUTTONS
      -------------------------------------------------
      dashboard.section.buttons.val = {
        dashboard.button("f", "  Find File", ":FzfLua files<CR>"),
        dashboard.button("r", "  Recent Files", ":FzfLua oldfiles<CR>"),
        dashboard.button("g", "  Live Grep", ":FzfLua live_grep<CR>"),
        dashboard.button("c", "  Config", ":FzfLua files cwd=" .. vim.fn.stdpath("config") .. "<CR>"),
        dashboard.button("u", "󰄉  Update Plugins", ":Lazy update<CR>"),
        dashboard.button("l", "󰒲  Lazy", ":Lazy<CR>"),
        dashboard.button("q", "  Quit", ":qa<CR>"),
      }

      for _, button in ipairs(dashboard.section.buttons.val) do
        button.opts.hl = "AlphaButtons"
        button.opts.hl_shortcut = "AlphaShortcut"
      end

      -------------------------------------------------
      -- FOOTER
      -------------------------------------------------
      dashboard.section.footer.val = { "" }
      dashboard.section.footer.opts.hl = "AlphaFooter"

      -------------------------------------------------
      -- LAYOUT
      -------------------------------------------------
      dashboard.config.layout = {
        { type = "padding", val = 2 },
        dashboard.section.header,
        { type = "padding", val = 1 },
        quote,
        { type = "padding", val = 2 },
        dashboard.section.buttons,
        { type = "padding", val = 1 },
        dashboard.section.footer,
      }

      -------------------------------------------------
      -- SETUP
      -------------------------------------------------
      alpha.setup(dashboard.opts)

      -------------------------------------------------
      -- REMOVE TILDES
      -------------------------------------------------
      vim.api.nvim_create_autocmd("User", {
        pattern = "AlphaReady",
        once = true,
        callback = function()
          vim.opt_local.fillchars = { eob = " " }
        end,
      })

      -------------------------------------------------
      -- STARTUP STATS
      -------------------------------------------------
      vim.api.nvim_create_autocmd("User", {
        once = true,
        pattern = "LazyVimStarted",
        callback = function()
          local stats = require("lazy").stats()
          local ms = math.floor(stats.startuptime * 100) / 100

          dashboard.section.footer.val = {
            "",
            "⚡ Loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms .. "ms",
            "💻 Welcome back, Elton",
          }

          pcall(vim.cmd.AlphaRedraw)
        end,
      })
    end,
  },
}
