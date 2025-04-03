" Load skeleton for new empty Python files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/python.py
endif
setlocal tabstop=4
setlocal shiftwidth=4
setlocal expandtab
