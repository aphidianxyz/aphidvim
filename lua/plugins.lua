vim.pack.add({

    { src = 'https://github.com/nvim-treesitter/nvim-treesitter', lazy = false, build = ':TSUpdate' },
    { src = 'https://github.com/ribru17/bamboo.nvim' },
})

-- cleanup non-active plugins
local inactive = vim.iter(vim.pack.get())
 :filter(function(x) return not x.active end)
 :map(function(x) return x.spec.name end)
 :totable()

vim.pack.del(inactive)
