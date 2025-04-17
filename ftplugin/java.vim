if &filetype != 'java'
  finish
endif

" Load skeleton for new empty Java files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/java.java
endif

setlocal comments=:// commentstring=//\ %s
setlocal tabstop=4
setlocal shiftwidth=4
setlocal expandtab
