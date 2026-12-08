" ~/.vimrc — sensible defaults

set nocompatible
filetype plugin indent on
syntax on

" Line numbers, relative for easy jumps
set number
set relativenumber

" Indentation: 4 spaces, expand tabs
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set autoindent
set smartindent

" Search: incremental, highlight, smart case
set incsearch
set hlsearch
set ignorecase
set smartcase

" Quality of life
set ruler
set showcmd
set wildmenu
set scrolloff=5
set backspace=indent,eol,start
set clipboard=unnamedplus
set mouse=a
set encoding=utf-8
set laststatus=2

" No swap/backup clutter in working dirs
set noswapfile
set nobackup
set undofile
set undodir=~/.vim/undodir

" Leader key
let mapleader = " "

" Clear search highlight with <leader>h
nnoremap <leader>h :nohlsearch<CR>

" Quick save / quit
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>

" Move between windows with Ctrl + hjkl
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
