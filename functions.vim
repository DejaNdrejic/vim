" functions
" -------------------------------------------------------------------------------------------------------

" SNIPPETS
let g:snippets_dir = '~/.vim/snippets'
let g:loaded_snippets = {}

" Global function definition
function! LoadSnippets()
  let l:ft = &filetype
  if empty(l:ft) | return | endif

  if !has_key(g:loaded_snippets, l:ft)
    let l:snippet_file = expand(g:snippets_dir) . '/' . l:ft . '.vim'
    if filereadable(l:snippet_file)
      execute 'source ' . l:snippet_file
      let g:loaded_snippets[l:ft] = 1
    endif
  endif
endfunction

" Snippet expansion function
function! ExpandSnippet()
  if pumvisible() || !exists('b:snippets')
    return "\<Tab>" 
  endif
  
  let l:line = getline('.')[0:col('.')-2]
  let l:last_word = matchstr(l:line, '\S\+$')

  for [l:trigger, l:expansion] in items(b:snippets)
    if l:line ==# l:trigger || l:last_word ==# l:trigger
      let l:backspaces = repeat("\<BS>", strlen(l:trigger))
      return l:backspaces . l:expansion
    endif
  endfor
  
  return "\<Tab>"
endfunction

" GIT
"
" function to show git branch
function! GitBranch()
  let b:gitbranch=""
  if &modifiable
    try
      let l:dir=expand('%:p:h')
      let l:gitrevparse = system("git -C ".l:dir." rev-parse --abbrev-ref HEAD")
      if !v:shell_error
        let b:gitbranch="(".substitute(l:gitrevparse, '\n', '', 'g').") "
      endif
    catch
    endtry
  endif
endfunction

" Customize fold text
function! CustomFoldText()
    return getline(v:foldstart) . ' ... '
endfunction

