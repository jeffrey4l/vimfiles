""""""""""""""""""""""""
" Global Configuration "
""""""""""""""""""""""""
" Valid Options: [ nerdtree, nvim-tree, no ]
let g:tree_plugin = 'nerdtree'
" let g:tree_plugin = 'nvim-tree'
" Valid Options: [ fzf, ctrlp, no ]
let g:fuzz_plugin = 'fzf'
" Valid Options: [ nvim-comment, nerdcommenter ]
let g:commenter = 'nerdcommenter'
" Valid Options: [ monokai, doom-one ]
if !exists("g:colorschema")
  "let g:colorschema = 'tokyonight'
  "let g:colorschema = 'OceanicNext'
  let g:rehash256 = 1
  if &diff
    let g:colorschema = 'molokai-transparent'
  else
    let g:colorschema = 'molokai'
  endif
endif

" Valid Options: [ coc, cmp, coq ]
let g:completion = 'coc'

" Valid Options: [ codeium, doubao, github, avante ]
let g:ai_plugin = 'avante'

call plug#begin('~/.vim/plugged')

Plug 'Einenlum/yaml-revealer'
"""""""""""""""
" colorschema "
"""""""""""""""
if g:colorschema == 'doom-one'
  Plug 'romgrk/doom-one.vim'
elseif g:colorschema == 'tokyonight'
  Plug 'folke/tokyonight.nvim', {'branch': 'main'}
elseif g:colorschema == 'OceanicNext'
  Plug 'mhartington/oceanic-next'
elseif g:colorschema == 'monokai'
  Plug 'sickill/vim-monokai'
endif
Plug 'tomasr/molokai'

"""""""""""""""""""
" quickfix window "
"""""""""""""""""""
Plug 'tpope/vim-unimpaired'

""""""""""
" syntax "
""""""""""
Plug 'Glench/Vim-Jinja2-Syntax'
Plug 'cespare/vim-toml'
Plug 'fatih/vim-go'
Plug 'vim-python/python-syntax'
Plug 'momota/cisco.vim'
" Plug 'elzr/vim-json'
Plug 'raimon49/requirements.txt.vim', {'for': 'requirements'}
Plug 'sukima/vim-tiddlywiki'
Plug 'cappyzawa/starlark.vim'
Plug 'vmware-tanzu/ytt.vim'
" Plug 'rafael84/vim-wsd'
"if has('nvim')
"	Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
"	Plug 'nvim-treesitter/nvim-treesitter-refactor'
"	Plug 'nvim-treesitter/playground'
"else
"	Plug 'sheerun/vim-polyglot'
"endif
Plug 'google/vim-jsonnet'
Plug 'sedan07/vim-mib'
Plug 'pangloss/vim-javascript'
Plug 'nathanalderson/yang.vim'
Plug 'lervag/vimtex'
Plug 'pgporada/vim-mtail'
Plug 'wgwoods/vim-systemd-syntax'
Plug 'Joorem/vim-haproxy'
" JSX and TSX syntax pretty highlighting
Plug 'maxmellon/vim-jsx-pretty'
Plug 'itkq/fluentd-vim'

"""""""""
" icons "
"""""""""
if has('nvim')
	" Plug 'kyazdani42/nvim-web-devicons'
  Plug 'nvim-tree/nvim-web-devicons' "or Plug 'echasnovski/mini.icons'
else
	Plug 'ryanoasis/vim-devicons'
endif

Plug 'pearofducks/ansible-vim'
Plug 'mustache/vim-mustache-handlebars'
Plug 'posva/vim-vue'

"""""""""
" align "
"""""""""
Plug 'Vonr/align.nvim'
Plug 'echasnovski/mini.align'
Plug 'godlygeek/tabular'
Plug 'easymotion/vim-easymotion'

""""""""
" tree "
""""""""
if has('nvim') && tree_plugin == "nvim-tree"
  Plug 'kyazdani42/nvim-tree.lua', {'tag': '*' }
else
	Plug 'scrooloose/nerdtree', { 'on':  'NERDTreeTabsToggle' }
	Plug 'jistr/vim-nerdtree-tabs'
endif

"""""""""""
" Outline "
"""""""""""
Plug 'majutsush/tagbar', { 'on': 'TagbarToggle' }
" Plug 'liuchengxu/vista.vim'
" Plug 'rbgrouleff/bclose.vim'

""""""""""""
" markdown "
""""""""""""
" Plug 'vim-pandoc/vim-pandoc'
" Plug 'vim-pandoc/vim-pandoc-syntax'
Plug 'tpope/vim-markdown'

""""""""""
" Editor "
""""""""""
" Plug 'simnalamburt/vim-mundo'
Plug 'Valloric/MatchTagAlways'
Plug 'mattn/emmet-vim'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-surround'
Plug 'gyim/vim-boxdraw'

if has('nvim') && commenter == 'nvim-comment'
  Plug 'terrortylor/nvim-comment'
elseif g:commenter == 'nerdcommenter'
  Plug 'preservim/nerdcommenter'
endif

Plug 'vim-scripts/YankRing.vim'
if has('nvim')
  Plug 'glacambre/firenvim', { 'do': { _ -> firenvim#install(0) } }
  " FiXME: not work with fzf
  " Plug 'dstein64/nvim-scrollview'
  " Plug 'romgrk/barbar.nvim'
  " Plug 'akinsho/nvim-bufferline.lua'
endif
Plug 'lilydjwg/fcitx.vim'
let g:fcitx5_remote = '/usr/bin/fcitx5-remote'

Plug 'reedes/vim-pencil'
" Better fold markers
" Plug 'dbmrq/vim-chalk'

"""""""""""""""
" Status Line "
"""""""""""""""
" Plug 'vim-airline/vim-airline'
if has("gui_running")
else
Plug 'nvim-lualine/lualine.nvim'
endif

if fuzz_plugin == 'ctrlp'
  Plug 'ctrlpvim/ctrlp.vim'
elseif fuzz_plugin == 'fzf'
  Plug 'junegunn/fzf.vim'
endif
Plug 'junegunn/vim-peekaboo'
let g:peekaboo_compact=1
let g:peekaboo_window='vert bo 50new'


"""""""""""
" Snippet "
"""""""""""
" conflict with coc.vim tab https://github.com/SirVer/ultisnips/issues/1052
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'

"""""""
" git "
"""""""
Plug 'tpope/vim-fugitive', Cond(!&diff, {'tag': '*'})
" vim-gitgutter 和 coc-git 功能是类似的, 像是都对大文件不友好
" Plug 'airblade/vim-gitgutter', Cond(!&diff)

Plug 'tpope/vim-rhubarb'
Plug 'hotwatermorning/auto-git-diff'
Plug 'inkarkat/vim-ingo-library'
Plug 'inkarkat/vim-CountJump'
Plug 'inkarkat/vim-ConflictMotions'

Plug 'vim-scripts/toggle_mouse'

""""""""
" Diff "
""""""""
" Trigger by `vimdiff -c ':let g:diffchar=1'`
Plug 'rickhowe/diffchar.vim', Cond(exists('g:diffchar'))
set diffopt+=internal,algorithm:patience
" https://stackoverflow.com/a/63609247
Plug 'will133/vim-dirdiff'
if &diff
  set wrap
endif


"""""""""""
" coc.vim "
"""""""""""
if stridx(g:completion, 'coc') >= 0
  Plug 'neoclide/coc.nvim', {
        \ 'branch': 'release'}
  Plug 'fannheyward/coc-pyright', { 'do': 'yarn install --frozen-lockfile && yarn build', 'for': 'python' }
  Plug 'yaegassy/coc-ruff', {'do': 'yarn install --frozen-lockfile'}
  Plug 'iamcco/coc-vimlsp', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  Plug 'josa42/coc-go', {
        \ 'tag': '*',
        \ 'for': 'go',
        \ 'do': 'yarn install --frozen-lockfile && yarn build'}
  Plug 'fannheyward/coc-sql', {'do': 'yarn install --frozen-lockfile && yarn build'}
  Plug 'kkiyama117/coc-toml', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  Plug 'josa42/coc-sh', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  " disable coc-git plugin in diff mode
  " Plug 'neoclide/coc-git', Cond(!&diff, {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'})
  " Plug 'neoclide/coc-json', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  Plug 'neoclide/coc-snippets', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  " Plug 'neoclide/coc-solargraph', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  " Plug 'neoclide/coc-yaml', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  Plug 'neoclide/coc-yank', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  " Plug 'clangd/coc-clangd', {'do': 'yarn install --frozen-lockfile && yarn build'}
  " Plug 'neoclide/coc-css', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  Plug 'neoclide/coc-highlight', {'do': 'yarn install --frozen-lockfile && yarn build'}
  " Plug 'neoclide/coc-java', {'do': 'yarn install --frozen-lockfile && yarn build'}
  Plug 'neoclide/coc-tsserver', {'tag': '*', 'do': 'yarn install --frozen-lockfile && yarn build'}
  Plug 'yaegassy/coc-esbonio', {'do': 'yarn install --frozen-lockfile'}
  Plug 'neoclide/coc-vimtex', {'do': 'yarn install --frozen-lockfile'}
  Plug 'iamcco/coc-diagnostic', {'do': 'yarn install --frozen-lockfile'}
  Plug 'fannheyward/coc-rust-analyzer', {'do': 'yarn install --frozen-lockfile'}
  Plug 'yaegassy/coc-ansible', {'do': 'yarn install --frozen-lockfile'}
endif
if stridx(g:completion, 'cmp') >= 0 && !has("gui_running")
  Plug 'neovim/nvim-lspconfig'

  Plug 'hrsh7th/cmp-nvim-lsp'
  Plug 'hrsh7th/cmp-buffer'
  Plug 'hrsh7th/cmp-path'
  Plug 'hrsh7th/cmp-cmdline'
  Plug 'hrsh7th/nvim-cmp'

  " https://github.com/hrsh7th/vim-vsnip
  Plug 'hrsh7th/vim-vsnip'
  Plug 'hrsh7th/vim-vsnip-integ'
  Plug 'hrsh7th/cmp-vsnip'
  Plug 'rafamadriz/friendly-snippets'

  " LuaSnip
  Plug 'L3MON4D3/LuaSnip'
  Plug 'saadparwaiz1/cmp_luasnip'

  Plug 'hrsh7th/cmp-calc'
endif
if stridx(g:completion, 'coq') >= 0
  Plug 'ms-jpq/coq_nvim', {'branch': 'coq'}
  Plug 'ms-jpq/coq.artifacts', {'branch': 'artifacts'}
  Plug 'ms-jpq/coq.thirdparty', {'branch': '3p'}
endif

""""""
" AI "
""""""

if has('nvim')
  if stridx(g:ai_plugin, 'codeium') >= 0
    Plug 'Exafunction/codeium.vim'
  endif
  if g:ai_plugin == 'avante'
    Plug 'yetone/avante.nvim', { 'branch': 'main', 'do': 'make' }

    Plug 'zbirenbaum/copilot.lua'

    Plug 'stevearc/dressing.nvim'
    Plug 'nvim-lua/plenary.nvim'
    Plug 'MunifTanjim/nui.nvim'
    Plug 'HakonHarnes/img-clip.nvim'
  endif
  if stridx(g:ai_plugin, 'doubao') >=0
    Plug 'chenxuan520/vim-ai-doubao'
  endif
  if g:ai_plugin == 'github'
    Plug 'github/copilot.vim'
    Plug 'zbirenbaum/copilot.lua'
    Plug 'nvim-lua/plenary.nvim'
    Plug 'CopilotC-Nvim/CopilotChat.nvim', { 'branch': 'canary' }
  endif
endif

Plug 'mileszs/ack.vim'

call plug#end()

let g:vim_ai_name="doubao"

let g:auto_git_diff_show_window_at_right=1

let g:python_highlight_all = 1

if !has("gui_running")

lua << END
require('lualine').setup()
END

endif

" Start interactive EasyAlign in visual mode (e.g. vipga)
xmap ga <Plug>(EasyAlign)

" Start interactive EasyAlign for a motion/text object (e.g. gaip)
nmap ga <Plug>(EasyAlign)
