" Load skeleton for new empty react files
if line('$') == 1 && getline(1) == ''
  silent! 0r ~/.vim/skeletons/react.jsx
endif
