" OPTIONS
"------------------------------------------------------------------------------------------------------------
"
" Disable Vi compatibility mode to enable Vim-specific features.
set nocompatible

" Set the window title to reflect the current file being edited.
set title

" Enable syntax highlighting for better code readability.
syntax on

" Search into subdirs
set path+=**

" Display the current mode (e.g., INSERT, NORMAL) in the status line.
set showmode

" Set complete values
set complete=.,w,b,u,t,i

" Configure completion menu: show even for one match, use longest common text.
set completeopt=menuone,noinsert,noselect

" Add system dictionary for spell checking and completion.
set dictionary+=/usr/share/dict/words

" pmenu height and weight
set pumheight=15
set pumwidth=30

" Highlight all search matches in the buffer.
set hlsearch

" Ignore case when searching (unless uppercase is used).
set ignorecase

" Override 'ignorecase' if the search pattern contains uppercase letters.
set smartcase

" Show search matches as you type.
set incsearch

" Color Consistency
if has("termguicolors")
    set termguicolors
endif
set background=dark

" StatusLine configuration
set laststatus=2
set statusline=
set statusline+=%f
set statusline+=\ 
set statusline+=%m
set statusline+=\ 
set statusline+=%r
set statusline+=\ 
set statusline+=%y
set statusline+=\ 
set statusline+=%{b:gitbranch}
set statusline+=\ 
set statusline+=%=
set statusline+=\ 
set statusline+=%n
set statusline+=\ 
set statusline+=%l
set statusline+=:
set statusline+=%c

" Allow backspace to delete indents, line endings, and start of insert.
set backspace=indent,eol,start

" Set the width of a tab character to 4 spaces.
set tabstop=2

" Set the number of spaces inserted for a tab in insert mode.
set softtabstop=2

" Enable smart tabbing (e.g., tabs at the start of a line, spaces elsewhere).
set smarttab

" Convert tabs to spaces for consistent formatting.
set expandtab

" Specify the location of the viminfo file for session persistence.
set viminfofile=/home/dexter/.viminfo

" Configure viminfo to save marks, registers, and command history.
set viminfo='1000,<50,s100,h

" Automatically indent new lines to match the previous line.
set autoindent

" Content aware indentaion
set smartindent

" Set the number of spaces for each step of (auto)indent.
set shiftwidth=2

" Display line numbers for easier navigation.
set number

" Show relative line numbers for easier movement with commands like 'j' and 'k'.
set relativenumber

" Display partial commands in the status line as they are typed.
set showcmd

" Highlight the current line for better visibility.
set cursorline

" Enable a graphical menu for command-line completion.
set wildmenu

" Redraw the screen only when necessary to improve performance.
set lazyredraw

" Highlight matching brackets, parentheses, and braces.
set showmatch


" Disable line wrapping for easier reading of long lines.
set nowrap

" Increase the command history to 1000 entries.
set history=1000

" Disables the intro message when starting Vim.
" Abbreviate everything you can
" Don't show ins-completion menu messages 
set shortmess+=a
set shortmess+=cI

" disable flash & beeps
set noerrorbells
set visualbell t_vb=

" Automatically save files before running commands like :make or :next.
set autowrite

" Allow switching buffers without saving changes to the current buffer.
set hidden

" Make the '~' operator behave like an operator (e.g., ~w to toggle case of a word).
set tildeop


" Set the maximum text width to 100 characters for automatic line wrapping.
set textwidth=80

" Enable backup files to prevent data loss.
set backup

" Enable persistent undo history across sessions.
set undofile

" Specify the directory for backup files.
set backupdir=~/.vim/backup//

" Specify the directory for undo files.
set undodir=~/.vim/undo//

" Auto-comment continuation
set formatoptions=croql

"Set folding options
set foldmethod=manual
set foldenable
set foldlevelstart=10
set foldcolumn=2
set foldtext=CustomFoldText()

" viewdir
set viewdir=~/.vim/view

"colors for completion
highlight Pmenu ctermbg=NONE ctermfg=LightGray 
highlight PmenuSel ctermbg=DarkGray ctermfg=White
highlight PmenuSbar ctermbg=NONE
highlight PmenuThumb ctermbg=NONE


