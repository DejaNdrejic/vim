" Load skeleton for new empty JS files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/javascript.js
endif
setlocal tabstop=2
setlocal shiftwidth=2
setlocal expandtab
