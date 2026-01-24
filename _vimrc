set nocompatible

filetype plugin on
filetype indent on

set number

syntax enable

set nobackup
set nowb

set autoindent
set expandtab
set tabstop=2
set shiftwidth=2
set softtabstop=2
set smartindent

set shell=pwsh

if has('win32')
  let g:plug_window = 'new'
  set shell=cmd.exe
  set shellcmdflag=/c
endif

let g:polyglot_disabled = ['markdown']

call plug#begin('~/.vim/plugged')
Plug 'prabirshrestha/vim-lsp'
Plug 'mattn/vim-lsp-settings'
Plug 'prabirshrestha/asyncomplete.vim'
Plug 'prabirshrestha/asyncomplete-lsp.vim'
Plug 'sheerun/vim-polyglot'
Plug 'tomasiser/vim-code-dark'
Plug 'jackguo380/vim-lsp-cxx-highlight'  " Better C/C++ highlighting via LSP
call plug#end()

autocmd FileType * setlocal shiftwidth=2 tabstop=2 softtabstop=2 expandtab smartindent
" Disable indent expressions that override your settings
set indentexpr=

set termguicolors
colorscheme codedark

let g:lsp_diagnostics_enabled = 1
let g:lsp_signs_enabled = 0
let g:lsp_diagnostics_echo_cursor = 0
let g:lsp_diagnostics_highlights_enabled = 0
let g:lsp_diagnostics_virtual_text_enabled = 0
" Show diagnostic message with gd
nmap <silent> ge :LspDocumentDiagnostics<CR> 

let g:asyncomplete_auto_popup = 1
let g:asyncomplete_auto_completeopt = 0
" Require minimum 3 characters for autocomplete
let g:asyncomplete_min_chars = 3
set completeopt=menuone,noinsert,noselect,preview

" Reduce delay before popup appears (milliseconds)
set updatetime=300

" Navigate autocomplete menu with Tab/S-Tab
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"

" Accept completion with Enter
inoremap <expr> <CR> pumvisible() ? asyncomplete#close_popup() : "\<CR>"

" Close popup with Escape
inoremap <expr> <Esc> pumvisible() ? asyncomplete#close_popup() : "\<Esc>"

" Force trigger autocomplete with Ctrl+Space
inoremap <expr> <C-Space> asyncomplete#force_refresh()

" Optional: Accept with Ctrl+Y (Vim default but more explicit)
inoremap <expr> <C-y> pumvisible() ? asyncomplete#close_popup() : "\<C-y>"
