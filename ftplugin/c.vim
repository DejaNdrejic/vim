if &filetype != 'c'
    finish
endif

" Load skeleton for new empty C files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/c.c
endif

setlocal comments=:# commentstring=#\ %s
setlocal tabstop=8
setlocal shiftwidth=8
setlocal noexpandtab  " Use hard tabs
