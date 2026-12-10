local vim = vim
local Plug = vim.fn['plug#']

vim.call('plug#begin')

Plug('nvim-lua/plenary.nvim') --Telescope dep
Plug('nvim-telescope/telescope.nvim')

Plug('navarasu/onedark.nvim')
Plug('folke/tokyonight.nvim')

Plug('nvim-treesitter/nvim-treesitter', { ['branch'] = 'main', ['do'] = ':TSUpdate' })

Plug('mbbill/undotree')

Plug('williamboman/mason.nvim')
Plug('williamboman/mason-lspconfig.nvim')
Plug('neovim/nvim-lspconfig')
Plug('hrsh7th/nvim-cmp')
Plug('hrsh7th/cmp-nvim-lsp')

Plug('nvim-tree/nvim-tree.lua')

Plug('nvim-lualine/lualine.nvim')

Plug('nvim-tree/nvim-web-devicons')

Plug('windwp/nvim-autopairs')

Plug('lervag/vimtex')

Plug('obsidian-nvim/obsidian.nvim', { ['tag'] = '*' })

vim.call('plug#end')
