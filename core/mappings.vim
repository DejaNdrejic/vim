" Mappings 
"-----------------------------------------------------------------------------------------------------
"
"unqoute selected text
vnoremap <Leader>u" :<C-U>'<,'>s/\v"(.*)"/\1/<CR>
vnoremap <Leader>u' :<C-U>'<,'>s/\v'(.*)'/\1/<CR>

"select complete item with enter/l like C-y
inoremap <silent><expr> <CR> pumvisible() ? "\<C-y>" :"\<CR>"

"use tab and s-tab for completion
inoremap <silent><expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <silent><expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"

" clear search highlights
nnoremap <leader>h :nohlsearch<CR>

" set spellchecking
nnoremap <leader>s :set spell<CR>

" no spell
nnoremap <leader>ns :set nospell<CR>

" save
nnoremap <leader>w :w<CR>

" quit
nnoremap <leader>q :q<CR>

" edit some current config file in a new buffer
nnoremap <leader>ef :vsplit %<CR>

" source current file
nnoremap <leader>so :echo "Sourcing current file"<CR>:source %<CR>

" enter snippet(trigger with Space in insert mode)
inoremap <silent> <C-j> <C-r>=ExpandSnippet()<CR>
nnoremap <silent> <C-j> i<C-r>=ExpandSnippet()<CR><Esc>

" YCM
nnoremap <leader>jd :YcmCompleter GoTo<CR>
nnoremap <leader>jr :YcmCompleter GoToReferences<CR>

