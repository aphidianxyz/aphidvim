-- leader
vim.g.mapleader = " "

-- plugins
vim.pack.add({

    { src = 'https://github.com/nvim-treesitter/nvim-treesitter', lazy = false, build = ':TSUpdate' },

    { src = 'https://github.com/ribru17/bamboo.nvim' },

    -- needed for lualine
    { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
    { src = 'https://github.com/nvim-lualine/lualine.nvim' },

    { src = 'https://github.com/akinsho/bufferline.nvim', tag = '*' },

})

-- cleanup plugins that are not defined above
local inactive = vim.iter(vim.pack.get())
 :filter(function(x) return not x.active end)
 :map(function(x) return x.spec.name end)
 :totable()

if next(inactive) ~= nil then
    vim.pack.del(inactive)
end

-- configs
require("core.options")
require("plugins.colorscheme")
require("plugins.lualine")
require("plugins.bufferline")
