local catppuccin = require('catppuccin')
local poisonbloom = require('poisonbloom')

---@type CatppuccinOptions
local opts = {
	flavour = 'auto',
	background = {
		dark = 'mocha',
		light = 'latte',
	},
	no_bold = true,
	color_overrides = {
		latte = poisonbloom.light,
		mocha = poisonbloom.dark,
	},
	highlight_overrides = {
		all = function(colors)
			local utils = require('catppuccin/utils/colors')

			return {
				-- Built-in highlights
				LspInlayHint = {
					fg = colors.overlay0,
					bg = 'NONE',
					style = { 'italic' },
				},
				Folded = {
					fg = colors.overlay0,
					bg = 'NONE',
					style = { 'italic' },
				},
				DiffAdd = { bg = utils.darken(colors.green, 0.1, colors.base) },
				DiffChange = { bg = utils.darken(colors.blue, 0.1, colors.base) },
				DiffText = { bg = utils.darken(colors.blue, 0.3, colors.base) },
				DiffDelete = { bg = utils.darken(colors.red, 0.1, colors.base) },
				CurSearch = {
					bg = utils.darken(colors.sky, 0.4, colors.base),
					fg = colors.text,
				},

				-- Macro recording banner
				MacroRecordingBanner = { fg = colors.base, bg = colors.red },

				-- Plugin `mini.indentscope`
				MiniIndentscopeSymbol = {
					fg = utils.darken(colors.overlay0, 0.4, colors.base),
				},

				-- Plugin `neo-tree`
				NeoTreeIndentMarker = {
					fg = utils.darken(colors.overlay0, 0.2, colors.base),
				},

				-- Plugin `codediff`
				CodeDiffFiller = {
					fg = utils.darken(colors.overlay0, 0.2, colors.base),
				},

				-- Plugin `bufferline`
				BufferLineDuplicate = { fg = colors.overlay1, bg = colors.mantle },
				BufferLineDuplicateVisible = { fg = colors.overlay1, bg = colors.base },
				BufferLineDuplicateSelected = { fg = colors.overlay1, bg = colors.base },
				BufferLineBufferVisible = { fg = colors.text, bg = colors.base },
				BufferLineTab = { fg = colors.overlay2, bg = colors.mantle },
				BufferLineTruncMarker = { fg = colors.overlay2, bg = colors.mantle },
				BufferLineFill = { bg = colors.mantle },

				-- Plugin `cursortab`
				CursorTabAddition = { link = 'DiffAdd' },
				CursorTabCompletion = { link = 'DiffAdd' },
				CursorTabDeletion = { link = 'DiffDelete' },
				CursorTabModification = { link = 'DiffChange' },
				CursorTabJumpText = { fg = colors.base, bg = colors.blue },
			}
		end,
	},
	auto_integrations = false,
	integrations = {
		treesitter = true,
		treesitter_context = true,
		-- The type requires `style`, which catppuccin fills in itself.
		---@diagnostic disable-next-line: missing-fields
		blink_cmp = {
			enabled = true,
		},
		gitsigns = true,
		neotree = true,
		indent_blankline = true,
		fzf = true,
		native_lsp = {
			enabled = true,
			virtual_text = {
				errors = { 'italic' },
				hints = { 'italic' },
				warnings = { 'italic' },
				information = { 'italic' },
			},
			underlines = {
				errors = { 'undercurl' },
				hints = { 'undercurl' },
				warnings = { 'undercurl' },
				information = { 'undercurl' },
			},
		},
	},
}

catppuccin.setup(opts)
