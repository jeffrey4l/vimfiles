if !has_key(plugs, 'nvim-treesitter') | finish | endif

lua <<EOF
require'nvim-treesitter.configs'.setup {
  -- one of "all", "maintained" (parsers with maintainers), or a list of languages
  ensure_installed = "all",
  -- ensure_installed = { "python", "go", "dockerfile", "java", "vim", "css", "bash", "c", "diff" },
  ignore_install = { }, -- List of parsers to ignore installing
  highlight = {
    enable = true,              -- false will disable the whole extension
    -- list of language that will be disabled
    disable = { "c", "rust", "yaml", "java" },
  },
  refactor = {
    highlight_current_scope = { enable = false },
		navigation = {
      enable = true,
      keymaps = {
        goto_definition = "gnd",
        list_definitions = "gnD",
        list_definitions_toc = "gO",
        goto_next_usage = "<a-*>",
        goto_previous_usage = "<a-#>",
      },
    },
  },
	indent = {
    enable = false
  },
  incremental_selection = {
    enable = false,
    keymaps = {
      init_selection = "gnn",
      node_incremental = "grn",
      scope_incremental = "grc",
      node_decremental = "grm",
    },
  },
}
EOF
