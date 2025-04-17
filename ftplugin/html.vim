if &filetype != 'html'
  finish
endif

" Load skeleton for new empty html file
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/html.html
endif

setlocal comments=s:<!--,m:\ \ ,e:--> commentstring=<!--\ %s\ -->
setlocal tabstop=2
setlocal shiftwidth=2
setlocal expandtab
setlocal noignorecase
