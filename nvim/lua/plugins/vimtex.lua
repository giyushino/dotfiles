return {
  {
    'lervag/vimtex',
    lazy = false, -- vimtex handles its own lazy-loading by filetype
    init = function()
      vim.g.vimtex_view_method = "zathura"
    end,
    config = function()
      vim.keymap.set('n', '<leader>h', ':VimtexCompile<CR>', { silent = true, desc = "VimTeX compile" })
      vim.keymap.set('n', '<leader>t', ':VimtexView<CR>', { silent = true, desc = "VimTeX view" })
    end,
  },
}
