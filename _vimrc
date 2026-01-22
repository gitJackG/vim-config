set nocompatible

filetype plugin on
filetype indent on

set number
set relativenumber

set wildmenu

set ruler

set cmdheight=1

set ignorecase
set smartcase
set hlsearch
set incsearch
set lazyredraw
set magic
set showmatch
set mat=2

set foldcolumn=0

syntax enable

set nobackup
set nowb

set expandtab

set shiftwidth=2
set tabstop=2

set lbr
set tw=500

set ai
set si
set wrap

set laststatus=2

if executable('pwsh')
  set shell=pwsh
  set shellcmdflag=-NoLogo\ -NoProfile\ -Command
  set shellquote=
  set shellxquote=
endif
