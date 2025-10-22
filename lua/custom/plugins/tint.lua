return {
  'levouh/tint.nvim',
  config = function()
    require('tint').setup {
      tint = -40,
      saturation = 0.8,
    }
  end,
}
