" Load skeleton for new empty Python files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/bash.sh
endif
