if &filetype != 'python'
  finish
endif

" Load skeleton for new empty Python files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/python.py
endif

" Local settings 
setlocal comments=:# commentstring=#\ %s
setlocal tabstop=4
setlocal shiftwidth=4
setlocal textwidth=88
setlocal expandtab
