if &filetype != 'markdown' 
  finish 
endif

" setlocal spell spelllang=en_us
setlocal complete+=k  " Dictionary completion
setlocal conceallevel=2
setlocal wrap linebreak
setlocal syntax=markdown

