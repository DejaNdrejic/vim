" Load skeleton for new empty html file
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/html.html
endif
setlocal tabstop=2
setlocal shiftwidth=2
setlocal expandtab
