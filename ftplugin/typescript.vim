" Load skeleton for new empty TS files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/typescript.ts
endif
