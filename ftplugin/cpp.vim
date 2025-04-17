if &filetype != 'cpp'
  finish
endif

" Load skeleton for new empty C++ files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/cpp.cpp
endif

setlocal comments=:// commentstring=//\ %s
