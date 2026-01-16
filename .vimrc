set nocompatible
filetype off

"enable folding
set foldmethod=indent
set foldlevel=99

nnoremap <space> za
"au BufRead, BufNewFile *.py, *.pyw, *.c, *.h

let g:ycm_autoclose_preview_window_after_completion=1
map <leader>g :YcmCompleter GoToDefinitionElseDeclaration<CR>


set encoding=utf-8
inoremap jf <ESC>
nnoremap <F3> :set hlsearch!<CR>
syntax on 
set number
set hlsearch	" highlight search results in file
set ignorecase 	" ignore case when searching
set incsearch	" highlight results as you're typing
set tabstop=4	" number of visual spaces per TAB
set softtabstop=4 " Number of spaces in tab when editing
set shiftwidth=4
set expandtab "Tab key is shortcut for x spaces
set cursorline " highlight current line
set wildmenu " visual autocomplete for command menu
set autoindent
