-- Magpie colorscheme engine, after Monet's "The Magpie" (1868-69).
-- colors/magpie.lua (light) and colors/purple.lua (dark) call M.load().
-- Set vim.g.magpie_transparent = true before loading for a see-through background.
local M = {}

M.palettes = {
  -- Snow-white page, lavender shadows, ink-black magpie text.
  light = {
    bg        = "#ecebf4", -- sunlit snow, lavender-tinted
    bg_dim    = "#e2e1f0", -- snow just out of the sun (cursorline, floats)
    bg_shade  = "#d4d2ea", -- the lavender shadow band across the road
    bg_deep   = "#c2bfe2", -- deep shadow (selection)
    fg        = "#2a2b47", -- the magpie, blue-black
    fg_soft   = "#47496e",
    muted     = "#7776a4", -- distant frosted trees
    faint     = "#b0aed0", -- snow-covered fence posts
    violet    = "#5546a8", -- long blue-violet shadows       (keywords)
    teal      = "#2f5fa6", -- the blue sheen on the wing      (functions)
    hedge     = "#356a86", -- cold river blue-teal            (strings)
    wood      = "#6b4a9e", -- indigo dusk on the fence        (types)
    rust      = "#9c3f74", -- lilac-rose frost                (numbers, constants)
    ochre     = "#80611a", -- low winter sun                  (small warm hints)
    mauve     = "#85508f", -- pink-lilac in the branches      (imports, macros)
    barn      = "#6158a6", -- periwinkle                      (parameters)
    green     = "#556642", -- the hedge under the snow        (git adds, ok)
    err       = "#b03a2e",
    warn      = "#8c5f0e",
    info      = "#45679c",
    hint      = "#3d7a6c",
    search      = "#c8d6f2",
    vt_err      = "#f0dcd8", vt_warn = "#efe6d2", vt_info = "#dde3ee", vt_hint = "#dbe8e4",
    diff_add    = "#dbe4d2", diff_change = "#e6e0cf", diff_delete = "#efd9d4", diff_text = "#ddd0a8",
    md = { "#dfdeee", "#dbe5e7", "#e7e0ee", "#e0e6d8", "#e9dfe8", "#efdcd4" },
    term = {
      "#2a2b47", "#b03a2e", "#556642", "#80611a", "#5546a8", "#85508f", "#2f5fa6", "#c2bfe2",
      "#47496e", "#9c3f74", "#6b7d55", "#8c5f0e", "#45679c", "#a07a9c", "#4d8696", "#e2e1f0",
    },
  },

  -- Purple: the dark sibling of magpie — deep blue-violet page, lavender-white text.
  purple = {
    bg        = "#1b1b2c", -- snow under a night sky
    bg_dim    = "#232338", -- cursorline, floats
    bg_shade  = "#2d2c47", -- statusline, popup menu
    bg_deep   = "#3b3961", -- selection
    fg        = "#dddcf0", -- moonlit snow
    fg_soft   = "#b3b2d6",
    muted     = "#76759f", -- frosted trees in the dark
    faint     = "#4a496f",
    violet    = "#a493f2", -- keywords
    teal      = "#82a6f2", -- functions
    hedge     = "#7fb8cc", -- strings
    wood      = "#c2a3f0", -- types
    rust      = "#e895c4", -- numbers, constants
    ochre     = "#dcb76e", -- small warm hints
    mauve     = "#d39bdb", -- imports, macros
    barn      = "#b9bdf5", -- parameters
    green     = "#97c48d", -- git adds, ok
    err       = "#f2817a",
    warn      = "#e4b462",
    info      = "#82a6f2",
    hint      = "#82c9b8",
    search      = "#3a4a78",
    vt_err      = "#3a2230", vt_warn = "#38302a", vt_info = "#252f4a", vt_hint = "#223640",
    diff_add    = "#25362e", diff_change = "#2f2d42", diff_delete = "#3d2230", diff_text = "#45406a",
    md = { "#2c2850", "#22304a", "#30264a", "#243428", "#36263f", "#3d2433" },
    term = {
      "#2d2c47", "#f2817a", "#97c48d", "#dcb76e", "#a493f2", "#d39bdb", "#82a6f2", "#b3b2d6",
      "#76759f", "#e895c4", "#b4d9aa", "#e4b462", "#a3bff7", "#e3b8ea", "#7fb8cc", "#dddcf0",
    },
  },
}

function M.load(variant)
  local c = M.palettes[variant]
  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
  vim.o.background = variant == "light" and "light" or "dark"
  vim.g.colors_name = variant == "light" and "magpie" or variant

  local bg = vim.g.magpie_transparent and "NONE" or c.bg

  local groups = {
    -- editor UI
    Normal         = { fg = c.fg, bg = bg },
    NormalNC       = { link = "Normal" },
    NormalFloat    = { fg = c.fg, bg = c.bg_dim },
    FloatBorder    = { fg = c.muted, bg = c.bg_dim },
    FloatTitle     = { fg = c.violet, bg = c.bg_dim, bold = true },
    Cursor         = { fg = c.bg, bg = c.fg },
    CursorLine     = { bg = c.bg_dim },
    CursorColumn   = { link = "CursorLine" },
    ColorColumn    = { bg = c.bg_dim },
    LineNr         = { fg = c.faint },
    CursorLineNr   = { fg = c.violet, bold = true },
    SignColumn     = { bg = bg },
    FoldColumn     = { fg = c.faint, bg = bg },
    Folded         = { fg = c.muted, bg = c.bg_dim, italic = true },
    EndOfBuffer    = { fg = c.bg },
    NonText        = { fg = c.faint },
    Whitespace     = { fg = c.bg_deep },
    SpecialKey     = { fg = c.faint },
    Conceal        = { fg = c.muted },
    VertSplit      = { fg = c.bg_deep },
    WinSeparator   = { fg = c.bg_deep },
    StatusLine     = { fg = c.fg_soft, bg = c.bg_shade },
    StatusLineNC   = { fg = c.muted, bg = c.bg_dim },
    TabLine        = { fg = c.muted, bg = c.bg_dim },
    TabLineFill    = { bg = c.bg_dim },
    TabLineSel     = { fg = c.fg, bg = bg, bold = true },
    WinBar         = { fg = c.fg_soft },
    WinBarNC       = { fg = c.muted },
    Visual         = { bg = c.bg_deep },
    VisualNOS      = { link = "Visual" },
    Search         = { fg = c.fg, bg = c.search },
    IncSearch      = { fg = c.bg, bg = c.ochre },
    CurSearch      = { link = "IncSearch" },
    Substitute     = { fg = c.bg, bg = c.rust },
    MatchParen     = { fg = c.rust, bold = true, underline = true },
    Pmenu          = { fg = c.fg, bg = c.bg_shade },
    PmenuSel       = { fg = c.bg, bg = c.violet },
    PmenuSbar      = { bg = c.bg_shade },
    PmenuThumb     = { bg = c.faint },
    PmenuKind      = { fg = c.teal, bg = c.bg_shade },
    PmenuExtra     = { fg = c.muted, bg = c.bg_shade },
    WildMenu       = { link = "PmenuSel" },
    Directory      = { fg = c.violet },
    Title          = { fg = c.violet, bold = true },
    Question       = { fg = c.hedge },
    MoreMsg        = { fg = c.hedge },
    ModeMsg        = { fg = c.fg_soft, bold = true },
    ErrorMsg       = { fg = c.err },
    WarningMsg     = { fg = c.warn },
    QuickFixLine   = { bg = c.bg_shade, bold = true },
    SpellBad       = { sp = c.err, undercurl = true },
    SpellCap       = { sp = c.warn, undercurl = true },
    SpellLocal     = { sp = c.info, undercurl = true },
    SpellRare      = { sp = c.mauve, undercurl = true },

    -- syntax
    Comment        = { fg = c.muted, italic = true },
    Constant       = { fg = c.rust },
    String         = { fg = c.hedge },
    Character      = { fg = c.hedge },
    Number         = { fg = c.rust },
    Boolean        = { fg = c.rust, bold = true },
    Float          = { link = "Number" },
    Identifier     = { fg = c.fg },
    Function       = { fg = c.teal },
    Statement      = { fg = c.violet },
    Conditional    = { fg = c.violet },
    Repeat         = { fg = c.violet },
    Label          = { fg = c.mauve },
    Operator       = { fg = c.fg_soft },
    Keyword        = { fg = c.violet },
    Exception      = { fg = c.violet },
    PreProc        = { fg = c.mauve },
    Include        = { fg = c.mauve },
    Define         = { fg = c.mauve },
    Macro          = { fg = c.mauve },
    PreCondit      = { fg = c.mauve },
    Type           = { fg = c.wood },
    StorageClass   = { fg = c.violet },
    Structure      = { fg = c.wood },
    Typedef        = { fg = c.wood },
    Special        = { fg = c.ochre },
    SpecialChar    = { fg = c.ochre },
    Tag            = { fg = c.teal },
    Delimiter      = { fg = c.fg_soft },
    SpecialComment = { fg = c.muted, bold = true },
    Debug          = { fg = c.rust },
    Underlined     = { underline = true },
    Bold           = { bold = true },
    Italic         = { italic = true },
    Ignore         = { fg = c.faint },
    Error          = { fg = c.err },
    Todo           = { fg = c.bg, bg = c.ochre, bold = true },
    Added          = { fg = c.green },
    Changed        = { fg = c.ochre },
    Removed        = { fg = c.err },

    -- treesitter
    ["@variable"]                 = { fg = c.fg },
    ["@variable.builtin"]         = { fg = c.mauve, italic = true },
    ["@variable.parameter"]       = { fg = c.barn },
    ["@variable.member"]          = { fg = c.fg_soft },
    ["@property"]                 = { fg = c.fg_soft },
    ["@constant"]                 = { fg = c.rust },
    ["@constant.builtin"]         = { fg = c.rust, bold = true },
    ["@module"]                   = { fg = c.wood },
    ["@label"]                    = { fg = c.mauve },
    ["@string"]                   = { fg = c.hedge },
    ["@string.escape"]            = { fg = c.ochre },
    ["@string.regexp"]            = { fg = c.ochre },
    ["@string.special"]           = { fg = c.ochre },
    ["@string.special.url"]       = { fg = c.info, underline = true },
    ["@character"]                = { fg = c.hedge },
    ["@number"]                   = { fg = c.rust },
    ["@boolean"]                  = { link = "Boolean" },
    ["@type"]                     = { fg = c.wood },
    ["@type.builtin"]             = { fg = c.wood, italic = true },
    ["@attribute"]                = { fg = c.mauve },
    ["@function"]                 = { fg = c.teal },
    ["@function.builtin"]         = { fg = c.teal, italic = true },
    ["@function.call"]            = { fg = c.teal },
    ["@function.macro"]           = { fg = c.mauve },
    ["@function.method"]          = { fg = c.teal },
    ["@constructor"]              = { fg = c.wood },
    ["@operator"]                 = { fg = c.fg_soft },
    ["@keyword"]                  = { fg = c.violet },
    ["@keyword.function"]         = { fg = c.violet, italic = true },
    ["@keyword.return"]           = { fg = c.violet, bold = true },
    ["@keyword.import"]           = { fg = c.mauve },
    ["@keyword.operator"]         = { fg = c.violet },
    ["@punctuation"]              = { fg = c.fg_soft },
    ["@punctuation.special"]      = { fg = c.ochre },
    ["@comment"]                  = { link = "Comment" },
    ["@comment.todo"]             = { link = "Todo" },
    ["@comment.error"]            = { fg = c.bg, bg = c.err, bold = true },
    ["@comment.warning"]          = { fg = c.bg, bg = c.warn, bold = true },
    ["@comment.note"]             = { fg = c.bg, bg = c.info, bold = true },
    ["@tag"]                      = { fg = c.teal },
    ["@tag.attribute"]            = { fg = c.barn },
    ["@tag.delimiter"]            = { fg = c.muted },
    ["@markup.heading"]           = { fg = c.violet, bold = true },
    ["@markup.heading.1"]         = { fg = c.violet, bold = true },
    ["@markup.heading.2"]         = { fg = c.teal, bold = true },
    ["@markup.heading.3"]         = { fg = c.wood, bold = true },
    ["@markup.heading.4"]         = { fg = c.hedge, bold = true },
    ["@markup.heading.5"]         = { fg = c.mauve, bold = true },
    ["@markup.heading.6"]         = { fg = c.rust, bold = true },
    ["@markup.strong"]            = { bold = true },
    ["@markup.italic"]            = { italic = true },
    ["@markup.strikethrough"]     = { strikethrough = true },
    ["@markup.underline"]         = { underline = true },
    ["@markup.quote"]             = { fg = c.muted, italic = true },
    ["@markup.math"]              = { fg = c.teal },
    ["@markup.link"]              = { fg = c.info },
    ["@markup.link.label"]        = { fg = c.violet },
    ["@markup.link.url"]          = { fg = c.info, underline = true },
    ["@markup.raw"]               = { fg = c.wood },
    ["@markup.list"]              = { fg = c.ochre },
    ["@markup.list.checked"]      = { fg = c.green },
    ["@markup.list.unchecked"]    = { fg = c.muted },
    ["@diff.plus"]                = { link = "Added" },
    ["@diff.minus"]               = { link = "Removed" },
    ["@diff.delta"]               = { link = "Changed" },

    -- LSP semantic tokens
    ["@lsp.type.namespace"]       = { link = "@module" },
    ["@lsp.type.parameter"]       = { link = "@variable.parameter" },
    ["@lsp.type.property"]        = { link = "@property" },
    ["@lsp.type.variable"]        = {},
    ["@lsp.type.decorator"]       = { link = "@attribute" },
    ["@lsp.mod.readonly"]         = {},
    ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
    LspReferenceText              = { bg = c.bg_shade },
    LspReferenceRead              = { bg = c.bg_shade },
    LspReferenceWrite             = { bg = c.bg_shade, underline = true },
    LspSignatureActiveParameter   = { fg = c.rust, bold = true },
    LspInlayHint                  = { fg = c.faint, italic = true },

    -- diagnostics
    DiagnosticError            = { fg = c.err },
    DiagnosticWarn             = { fg = c.warn },
    DiagnosticInfo             = { fg = c.info },
    DiagnosticHint             = { fg = c.hint },
    DiagnosticOk               = { fg = c.green },
    DiagnosticUnderlineError   = { sp = c.err, undercurl = true },
    DiagnosticUnderlineWarn    = { sp = c.warn, undercurl = true },
    DiagnosticUnderlineInfo    = { sp = c.info, undercurl = true },
    DiagnosticUnderlineHint    = { sp = c.hint, undercurl = true },
    DiagnosticVirtualTextError = { fg = c.err, bg = c.vt_err, italic = true },
    DiagnosticVirtualTextWarn  = { fg = c.warn, bg = c.vt_warn, italic = true },
    DiagnosticVirtualTextInfo  = { fg = c.info, bg = c.vt_info, italic = true },
    DiagnosticVirtualTextHint  = { fg = c.hint, bg = c.vt_hint, italic = true },
    DiagnosticUnnecessary      = { fg = c.muted },
    DiagnosticDeprecated       = { strikethrough = true },

    -- diff
    DiffAdd        = { bg = c.diff_add },
    DiffChange     = { bg = c.diff_change },
    DiffDelete     = { fg = c.err, bg = c.diff_delete },
    DiffText       = { bg = c.diff_text },

    -- nvim-cmp
    CmpItemAbbrMatch      = { fg = c.violet, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = c.violet },
    CmpItemAbbrDeprecated = { fg = c.muted, strikethrough = true },
    CmpItemMenu           = { fg = c.muted, italic = true },
    CmpItemKindFunction   = { fg = c.teal },
    CmpItemKindMethod     = { fg = c.teal },
    CmpItemKindVariable   = { fg = c.fg_soft },
    CmpItemKindKeyword    = { fg = c.violet },
    CmpItemKindClass      = { fg = c.wood },
    CmpItemKindModule     = { fg = c.wood },
    CmpItemKindSnippet    = { fg = c.mauve },
    CmpItemKindText       = { fg = c.hedge },

    -- snacks
    SnacksPickerDir        = { fg = c.muted },
    SnacksPickerFile       = { fg = c.fg },
    SnacksPickerMatch      = { fg = c.violet, bold = true },
    SnacksBorder           = { fg = c.faint },
    SnacksDashboardHeader  = { fg = c.violet },
    SnacksDashboardIcon    = { fg = c.teal },
    SnacksDashboardKey     = { fg = c.rust },
    SnacksDashboardDesc    = { fg = c.fg_soft },
    SnacksDashboardFooter  = { fg = c.muted },
    SnacksDashboardTitle   = { fg = c.violet, bold = true },
    SnacksDashboardDir     = { fg = c.muted },

    -- render-markdown
    RenderMarkdownCode     = { bg = c.bg_dim },
    RenderMarkdownH1Bg     = { bg = c.md[1] },
    RenderMarkdownH2Bg     = { bg = c.md[2] },
    RenderMarkdownH3Bg     = { bg = c.md[3] },
    RenderMarkdownH4Bg     = { bg = c.md[4] },
    RenderMarkdownH5Bg     = { bg = c.md[5] },
    RenderMarkdownH6Bg     = { bg = c.md[6] },

    -- gitsigns
    GitSignsAdd    = { fg = c.green },
    GitSignsChange = { fg = c.ochre },
    GitSignsDelete = { fg = c.err },

    -- python bits carried over from the other themes
    pythonDecorator = { link = "@attribute" },
  }

  for group, opts in pairs(groups) do vim.api.nvim_set_hl(0, group, opts) end
  for i, col in ipairs(c.term) do vim.g["terminal_color_" .. (i - 1)] = col end
end

return M
