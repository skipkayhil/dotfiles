-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
  {
    "RRethy/base16-nvim",
    lazy = false,
    priority = 1000,
    config = function(_, opts)
      vim.cmd.colorscheme("base16-harmonic-evil")
    end
  },
  {
    "nvim-mini/mini.statusline",
    opts = {
      use_icons = false,
    },
  },
  {
    "nvim-mini/mini.diff",
    opts = {
      view = {
        style = "number",
      },
    },
  },
  {
    "nvim-mini/mini.pick",
    cmd = "Coauthor",
    opts = {
      options = {
        content_from_bottom = true
      },
    },
    keys = {
      {
        "<C-p>",
        function()
          require("mini.pick").builtin.cli({
            command = {
              "fd",
              "--type", "file",
              "--follow",
              "--hidden",
              "--exclude", ".git",
            },
          })
        end,
        desc = "Fuzzy find files",
      },
    },
    config = function(_, opts)
      local pick = require("mini.pick")
      pick.setup(opts)

      vim.api.nvim_create_user_command("Coauthor", function()
        pick.builtin.cli({
          command = {
            "git",
            "shortlog",
            "-sne",
            "--all",
          },
          postprocess = function(lines)
            return vim.tbl_map(function(line)
              return (line:gsub("^%s*%d+%s+", ""))
            end, lines)
          end,
        }, {
          source = {
            name = "Coauthor",
            choose = function(author)
              local target = pick.get_picker_state().windows.target
              local buf = vim.api.nvim_win_get_buf(target)
              local row = vim.api.nvim_win_get_cursor(target)[1]

              vim.api.nvim_buf_set_lines(
                buf,
                row - 1,
                row - 1,
                true,
                { "Co-authored-by: " .. author }
              )
            end,
          },
        })
      end, {
      desc = "Insert Co-authored-by trailer",
    })
  end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    config = function()
      local TS = require("nvim-treesitter")

      local langs = {
        "c",
        "lua",
        "markdown",
        "ruby",
        "rust",
      }

      TS.install(langs)

      vim.api.nvim_create_autocmd("FileType", {
        pattern = langs,
        callback = function() vim.treesitter.start() end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    opts = {
      multiline_threshold = 5,
    }
  },
  {
    "neovim/nvim-lspconfig",
  },
}, {
  ui = {
    icons = {
      cmd = "⌘",
      config = "🛠",
      event = "📅",
      ft = "📂",
      init = "⚙",
      keys = "🗝",
      plugin = "🔌",
      runtime = "💻",
      require = "🌙",
      source = "📄",
      start = "🚀",
      task = "📌",
      lazy = "💤 ",
    },
  },
})

vim.api.nvim_create_user_command("GBrowse", function(opts)
  local path = vim.api.nvim_buf_get_name(0)

  if path == "" then
    vim.notify("No file associated with buffer", vim.log.levels.ERROR)
    return
  end

  local args = { "sdev", "browse", path }

  if opts.range > 0 then
    vim.list_extend(args, {
      "--lines",
      string.format("%d:%d", opts.line1, opts.line2),
    })
  end

  vim.system(args, { text = true }, function(result)
    vim.schedule(function()
      if result.code ~= 0 then
        vim.notify(result.stderr, vim.log.levels.ERROR)
        return
      end

      local url = vim.trim(result.stdout)
      vim.api.nvim_echo({ { url } }, true, {})

      if opts.bang then
        vim.fn.setreg("+", url)
      else
        vim.ui.open(url)
      end
    end)
  end)
end, {
  range = true,
  bang = true,
  desc = "Browse current file or line range",
})

vim.filetype.add({
  extension = {
    ejson = 'json'
  }
})

vim.lsp.enable({
  'ruby_lsp',
  'rust_analyzer',
})

vim.opt.laststatus = 2
vim.opt.mouse = "a"

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Trigger async updates faster
vim.opt.updatetime = 100

-- Keymapping timeout
vim.opt.timeout = true
vim.opt.timeoutlen = 3000
vim.opt.ttimeoutlen = 100

-- Text Formatting
vim.opt.autoindent = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.smarttab = true
vim.opt.tabstop = 2
vim.opt.textwidth = 80
vim.opt.wrap = false

vim.opt.termguicolors = true
