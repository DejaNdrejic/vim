" Load skeleton for new empty Java files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/java.java
endif
setlocal tabstop=4
setlocal shiftwidth=4
setlocal expandtab
