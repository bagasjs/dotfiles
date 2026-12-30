set nocompatible
set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab 

set scrolloff=8
set updatetime=50

set nowrap
set noswapfile 
set nohlsearch 
set incsearch
set clipboard=unnamed,unnamedplus
set nobackup
set notermguicolors
set noundofile
set noshowmatch

let g:mapleader = " "
let g:maplocalleader = " "
let g:netrw_banner=0

let loaded_matchparen = 1

filetype plugin on
syntax on

"For windows only
set noerrorbells
set visualbell
set t_vb=

set number
set relativenumber
set numberwidth=6
augroup terminal_settings
    autocmd!
    autocmd TerminalOpen * setlocal nonumber norelativenumber
augroup END
augroup elysia
    autocmd!
    autocmd BufNewFile,BufRead *.blade.php set filetype=html
    autocmd BufNewFile,BufRead *.ely set filetype=rust
augroup END

nnoremap j gj
nnoremap k gk
nnoremap <leader>fe <CMD>Explore<CR>

nnoremap <M-j> <cmd>m .+1<cr>==
nnoremap <M-k> <cmd>m .-2<cr>==
inoremap <M-j> <esc><cmd>m .+1<cr>==gi
inoremap <M-k> <esc><cmd>m .-2<cr>==gi 
vnoremap <M-j> :m '>+1<cr>gv=gv
vnoremap <M-k> :m '<-2<cr>gv=gv
nnoremap - $

vnoremap < <gv
vnoremap > >gv
xnoremap < <gv
xnoremap > >gv

nnoremap <leader><tab><tab> <cmd>tabnew<cr>
nnoremap <leader><tab>d <cmd>tabclose<cr>
nnoremap <leader><tab>] <cmd>tabnext<cr>
nnoremap <leader><tab>[ <cmd>tabprevious<cr>
nnoremap <leader><tab>t <CMD>tab term<CR>
tnoremap <ESC> <C-\><C-n>

" Set color scheme
let g:custom_colorscheme = "habamax-custom"
if index(getcompletion('', 'color'), g:custom_colorscheme) >= 0
    execute "colorscheme " . g:custom_colorscheme
endif

" Fuzzy Finding
" Now we can
" - Hit tab on :find this will autocomplete i.e. :find *.go
" - :buffer or :b will autocomplete
set path+=**
set wildmenu

set completeopt=menuone,noinsert,noselect
set complete=.,w,b,u,t

inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <CR> pumvisible() ? "\<C-y>" : "\<CR>"

set runtimepath^=$HOME/vimfiles
