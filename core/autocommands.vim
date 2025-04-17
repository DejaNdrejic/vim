" Autocommands
"
" call func to get git branch
augroup GetGitBranch
  autocmd!
  autocmd VimEnter,WinEnter,BufEnter * call GitBranch()
augroup END

" set config files as sh files
autocmd BufRead,BufNewFile *.conf set filetype=sh

" Persistent settings
autocmd bufwritepost * silent! mkview
autocmd bufreadpost * silent! loadview

" Snippets
augroup SnippetLoader
  autocmd!
  autocmd FileType * call LoadSnippets()
  " Clear snippets when buffer leaves
  autocmd BufWinLeave * if exists('b:snippets') | unlet b:snippets | endif
augroup END
