vim.lsp.enable({
	-- JavaScript, TypeScript, CSS, HTML
	'tsc',
	'eslint',
	'html',
	'cssls',
	'cssmodules_ls',
	'stylelint_lsp',
	'oxlint',

	-- Shell
	'bashls',

	-- Nushell
	'nushell',
	'nu_lint',

	-- Lua
	'lua_ls',
	'emmylua_ls',
	'selene3p_ls',

	-- Python
	'ty',
	'ruff',

	-- JSON
	'jsonls',

	-- YAML
	'yamlls',

	-- TOML
	'tombi',

	-- Markdown
	'markdown_oxide',
	'rumdl',

	-- Typst
	'tinymist',

	-- Docker
	'docker_language_server',
	'docker_compose_language_service',

	-- Terraform
	'terraformls',

	-- GitHub Actions
	'gh_actions_ls',

	-- Vim Script
	'vimls',

	-- Nix
	'nixd',

	-- Prose
	'typos_lsp',
	'harper_ls',
})
