-- leader 键
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
-- 行号
vim.opt.number = true
-- 使用表符和空格混合使用(一次tab4个空格，二次切换为8宽制表符)
vim.opt.shiftwidth = 4
vim.opt.softtabstop = -1
-- 自动缩进新行时保持缩进
vim.opt.smartindent = true
-- 相对行号
vim.opt.relativenumber = true

require("lsp")
require("plugins")
