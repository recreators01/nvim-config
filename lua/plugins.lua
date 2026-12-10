vim.pack.add({
    "https://github.com/folke/tokyonight.nvim",
    --
    "https://github.com/saghen/blink.lib",
    "https://github.com/saghen/blink.cmp",
    --
    "https://github.com/stevearc/conform.nvim",
    --
    "https://github.com/folke/which-key.nvim",
    --
    "https://github.com/nvim-treesitter/nvim-treesitter",
    --
    "https://github.com/nvim-mini/mini.pairs",
    --
    "https://github.com/nvim-mini/mini.ai",
    --
    "https://github.com/nvim-mini/mini.icons",
    --
    "https://github.com/MeanderingProgrammer/render-markdown.nvim",
})
--
vim.cmd.colorscheme("tokyonight")
--
local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup()
--
require("conform").setup({
    formatters_by_ft = {
	-- Conform will run multiple formatters sequentially
	python = { "ruff_fix", "ruff_format" },
	-- You can customize some of the format options for the filetype (:help conform.format)
	rust = { "rustfmt" },
    },

    default_format_opts = {
      lsp_format = "fallback",
    },
    -- Set up format-on-save
    format_on_save = { timeout_ms = 500 },
    -- Customize formatters
    formatters = {
	ruff_fix = {
	    command = "uvx",
	    prepend_args = { "ruff" },
	},
    
	ruff_format = {
	    command = "uvx",
	    prepend_args = { "ruff" },
	},
    },
})
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
--
require("which-key").add({
    {
      "<C-_>",
      function()
	  -- 终端窗口存在时隐藏
	  if
	      vim.g.toggle_term_win
	      and vim.api.nvim_win_is_valid(vim.g.toggle_term_win)
	  then
	      vim.api.nvim_set_current_win(vim.g.toggle_term_win)
	      vim.cmd("hide")
	      vim.g.toggle_term_win = nil
	      return
	  end

	  -- 终端 buffer 仍存在时重新打开
	  if
	      vim.g.toggle_term_buf
	      and vim.api.nvim_buf_is_valid(vim.g.toggle_term_buf)
	  then
	      vim.cmd("belowright split | resize 15")
	      vim.api.nvim_set_current_buf(vim.g.toggle_term_buf)
	      vim.cmd("startinsert")
	      vim.g.toggle_term_win = vim.api.nvim_get_current_win()
	      return
	  end

	  -- 创建新终端
	  vim.cmd("belowright split | resize 15 | terminal")
	  vim.cmd("startinsert")
	  vim.g.toggle_term_win = vim.api.nvim_get_current_win()
	  vim.g.toggle_term_buf = vim.api.nvim_get_current_buf()
      end,
      mode = { "n", "i", "t" },
      desc = "Toggle Terminal",
  },
  {
      "<leader>cr",
      function()
	  vim.lsp.codelens.run()
      end,
      desc = "Run CodeLens",
  },
  {
      "<leader>dl",
      function()
	  vim.diagnostic.setloclist()
      end,
      desc = "Show current buf diagnostic"
  },
  {
      "<leader>dq",
      function()
	  vim.diagnostic.setqflist()
      end,
      desc = "Show all buf diagnostic"
  }
})
--
vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        local ok = pcall(vim.treesitter.start, args.buf)
        if not ok then
            return
        end
	vim.wo[0][0].foldmethod = "expr"
	vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
	vim.wo[0][0].foldenable = false
	-- vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})
--
require("mini.pairs").setup()
require("mini.ai").setup()
require("mini.icons").setup()
