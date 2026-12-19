-- Sulphur theme (base16 Atelier Sulphurpool). Copied to lua/colors/init.lua by ~/nvim/bash/colors.sh.
return {
  "RRethy/base16-nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("base16-atelier-sulphurpool")

    -- Transparent background so the terminal's black/blurred background shows through
    local transparent_groups = {
      "Normal",
      "NormalNC",
      "NormalFloat",
      "FloatBorder",
      "SignColumn",
      "EndOfBuffer",
      "LineNr",
      "CursorLineNr",
      "VertSplit",
      "WinSeparator",
      "StatusLine",
      "StatusLineNC",
      "FoldColumn",
      "Folded",
      "Pmenu",
    }
    for _, group in ipairs(transparent_groups) do
      vim.api.nvim_set_hl(0, group, { bg = "none" })
    end
  end,
}
