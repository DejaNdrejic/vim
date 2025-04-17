" functions
" -------------------------------------------------------------------------------------------------------
" SNIPPETS
" Global config - set in .vimrc
if !exists('g:snippets_dir')
  let g:snippets_dir = expand('~/.vim/snippets')
endif

let g:loaded_snippets = {}

function! LoadSnippets()
  " Initialize buffer storage
  if !exists('b:snippets')
    let b:snippets = {}
  endif

  " Get current filetype
  let l:ft = &filetype
  if empty(l:ft) || !isdirectory(g:snippets_dir)
    return
  endif

  " Load only once per filetype
  if !has_key(g:loaded_snippets, l:ft)
    let l:snippet_file = g:snippets_dir . '/' . l:ft . '.vim'
    
    if filereadable(l:snippet_file)
      try
        execute 'source ' . fnameescape(l:snippet_file)
        let g:loaded_snippets[l:ft] = 1
      catch
        echoerr 'Error loading snippets: ' . v:exception
      endtry
    endif
  endif
endfunction

function! ExpandSnippet()
  if !exists('b:snippets') || empty(b:snippets) || mode() != 'i'
    return ''
  endif

  let l:line = getline('.')[0 : col('.')-2]  " Text before cursor
  let l:trigger = matchstr(l:line, '\S\+$')   " Last word before cursor

  " Check full line match first, then partial
  if has_key(b:snippets, l:line)
    let l:expansion = b:snippets[l:line]
    let l:backspaces = strlen(l:line)
  elseif has_key(b:snippets, l:trigger)
    let l:expansion = b:snippets[l:trigger]
    let l:backspaces = strlen(l:trigger)
  else
    return ''
  endif

  " Delete trigger and insert expansion
  return repeat("\<BS>", l:backspaces) . l:expansion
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

