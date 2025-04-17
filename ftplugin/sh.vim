if &filetype != 'sh'
    finish
endif

" Load skeleton for new empty Python files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/bash.sh
endif

setlocal comments=:# commentstring=#\ %s
setlocal tabstop=2
setlocal shiftwidth=2
setlocal expandtab
setlocal comments=:#
