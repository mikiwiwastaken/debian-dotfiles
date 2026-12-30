" =========================
" Options
" =========================

set nocompatible

set number
set relativenumber

set expandtab
set shiftwidth=2
set tabstop=2
set smartindent

set ignorecase
set smartcase

set signcolumn=yes
set cursorline
set scrolloff=8

set splitright
set splitbelow

set updatetime=250

set nobackup
set noswapfile

set noruler
set noshowcmd

set wildmenu
set wildmode=longest:full,full

set undofile
set undodir=~/.vim/undo//
call mkdir(expand('~/.vim/undo'), 'p', 0700)

set mouse=

" =========================
" Restore cursor position
" =========================

autocmd BufReadPost *
    \ if line("'\"") >= 1 && line("'\"") <= line("$") |
    \   execute "normal! g`\"" |
    \ endif

" =========================
" Basic mappings
" =========================

let mapleader = " "

inoremap jk <Esc>

nnoremap <Esc> :nohlsearch<CR>

nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>Q :quitall<CR>
nnoremap <leader>x :xit<CR>

nnoremap <C-s> :write<CR>
inoremap <C-s> <Esc>:write<CR>
vnoremap <C-s> <Esc>:write<CR>

" =========================
" Window navigation
" =========================

nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" =========================
" Move selected lines
" =========================

xnoremap <A-j> :move '>+1<CR>gv=gv
xnoremap <A-k> :move '<-2<CR>gv=gv

nnoremap <A-j> :move .+1<CR>==
nnoremap <A-k> :move .-2<CR>==

inoremap <A-j> <Esc>:move .+1<CR>==gi
inoremap <A-k> <Esc>:move .-2<CR>==gi

" =========================
" Visual line navigation
" =========================

nnoremap <expr> j v:count == 0 ? 'gj' : 'j'
nnoremap <expr> k v:count == 0 ? 'gk' : 'k'

xnoremap <expr> j v:count == 0 ? 'gj' : 'j'
xnoremap <expr> k v:count == 0 ? 'gk' : 'k'

" =========================
" Center cursor while scrolling
" =========================

nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

nnoremap n nzzzv
nnoremap N Nzzzv

" =========================
" Visual indentation
" =========================

vnoremap < <gv
vnoremap > >gv

" =========================
" Join lines
" =========================

nnoremap J mzJ`z

" =========================
" Clipboard / Delete
" =========================

xnoremap <leader>p "_dP

nnoremap <leader>d "_d
vnoremap <leader>d "_d

" =========================
" Select all
" =========================

nnoremap <leader>a ggVG

" =========================
" Undo breakpoints
" =========================

inoremap , ,<C-g>u
inoremap . .<C-g>u
inoremap ; ;<C-g>u

" =========================
" Blank lines
" =========================

nnoremap ]<Space> o<Esc>k
nnoremap [<Space> O<Esc>j

" =========================
" Search and replace
" =========================

nnoremap <leader>sr :%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>

vnoremap <leader>sr "hy:%s/<C-r>h/<C-r>h/gI<Left><Left><Left>

" =========================
" Buffers
" =========================

nnoremap <S-h> :bprevious<CR>
nnoremap <S-l> :bnext<CR>

nnoremap <leader>bd :bdelete<CR>
nnoremap <leader>bb :b#<CR>

" =========================
" Windows and splits
" =========================

nnoremap <leader>sv :vsplit<CR>
nnoremap <leader>sh :split<CR>
nnoremap <leader>se <C-w>=
nnoremap <leader>sx :close<CR>

nnoremap <C-Up> :resize +2<CR>
nnoremap <C-Down> :resize -2<CR>
nnoremap <C-Left> :vertical resize -2<CR>
nnoremap <C-Right> :vertical resize +2<CR>

" =========================
" Tabs
" =========================

nnoremap <Tab>n :tabnew<CR>
nnoremap <Tab>d :tabclose<CR>
nnoremap <Tab>l :tabnext<CR>
nnoremap <Tab>h :tabprevious<CR>

" =========================
" Toggles
" =========================

nnoremap <leader>uw :set wrap!<CR>
nnoremap <leader>un :set relativenumber!<CR>
nnoremap <leader>us :set spell!<CR>

" =========================
" Terminal
" =========================

nnoremap <silent> <leader>tt :botright terminal ++rows=12<CR>

tnoremap <Esc><Esc> <C-\><C-n>

tnoremap <C-h> <C-\><C-n><C-w>h
tnoremap <C-j> <C-\><C-n><C-w>j
tnoremap <C-k> <C-\><C-n><C-w>k
tnoremap <C-l> <C-\><C-n><C-w>l

" =========================
" Plugins
" =========================

call plug#begin('~/.vim/plugged')

Plug 'morhetz/gruvbox'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'justinmk/vim-dirvish'
Plug 'preservim/vim-markdown'
Plug 'itchyny/lightline.vim'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'jiangmiao/auto-pairs'
Plug 'tpope/vim-surround'
Plug 'airblade/vim-gitgutter'

call plug#end()

" =========================
" Colorscheme
" =========================

set background=dark

let g:gruvbox_contrast_dark = 'medium'
let g:gruvbox_italic = 1
let g:gruvbox_bold = 1

augroup TransparentBackground
    autocmd!
    autocmd ColorScheme * highlight Normal guibg=NONE ctermbg=NONE
    autocmd ColorScheme * highlight NormalNC guibg=NONE ctermbg=NONE
    autocmd ColorScheme * highlight SignColumn guibg=NONE ctermbg=NONE
    autocmd ColorScheme * highlight EndOfBuffer guibg=NONE ctermbg=NONE
    autocmd ColorScheme * highlight LineNr guibg=NONE ctermbg=NONE
    autocmd ColorScheme * highlight CursorLineNr guibg=NONE ctermbg=NONE
    autocmd ColorScheme * highlight Folded guibg=NONE ctermbg=NONE
    autocmd ColorScheme * highlight VertSplit guibg=NONE ctermbg=NONE
augroup END

colorscheme gruvbox

" =========================
" Syntax highlighting
" =========================

syntax enable
filetype on
filetype plugin on
filetype indent on

" =========================
" Fuzzy finder
" =========================

nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :Rg<CR>
nnoremap <leader>fb :Buffers<CR>

" =========================
" Statusline
" =========================

set laststatus=2
set noshowmode

let g:lightline = {
    \ 'colorscheme': 'gruvbox',
    \ 'component_function': {
    \   'cocstatus': 'coc#status'
    \ },
    \ 'active': {
    \   'left': [
    \     [ 'mode', 'paste' ],
    \     [ 'readonly', 'filename', 'modified' ]
    \   ],
    \   'right': [
    \     [ 'cocstatus' ],
    \     [ 'lineinfo' ],
    \     [ 'percent' ],
    \     [ 'filetype' ]
    \   ]
    \ }
    \ }

" =========================
" LSP
" =========================

let g:coc_global_extensions = [
    \ 'coc-tsserver',
    \ 'coc-html',
    \ 'coc-css',
    \ 'coc-json',
    \ 'coc-pyright',
    \ 'coc-sh',
    \ 'coc-prettier'
    \ ]

nmap <silent> gd <Plug>(coc-definition)

nmap <silent> gr <Plug>(coc-references)

nmap <silent> gi <Plug>(coc-implementation)

nnoremap <silent> K :call CocActionAsync('doHover')<CR>

nmap <leader>rn <Plug>(coc-rename)

nmap <leader>ca <Plug>(coc-codeaction)

nmap <silent> [d <Plug>(coc-diagnostic-prev)
nmap <silent> ]d <Plug>(coc-diagnostic-next)

nnoremap <leader>cf :call CocAction('format')<CR>

nnoremap <leader>cd :CocDiagnostics<CR>

" ==========================================
" GitGutter
" ==========================================

let g:gitgutter_map_keys = 0

nmap <silent> ]h <Plug>GitGutterNextHunk
nmap <silent> [h <Plug>GitGutterPrevHunk

nmap <silent> <leader>hs <Plug>GitGutterStageHunk
nmap <silent> <leader>hr <Plug>GitGutterUndoHunk
nmap <silent> <leader>hp <Plug>GitGutterPreviewHunk
