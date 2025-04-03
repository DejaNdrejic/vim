" Autocommands
"

" load snippets when filetype is detected
autocmd FileType * call LoadSnippets()

" call func to get git branch
augroup GetGitBranch
  autocmd!
  autocmd VimEnter,WinEnter,BufEnter * call GitBranch()
augroup END

" fix markdown syntax
autocmd! BufRead,BufNewFile *.md set filetype=markdown
autocmd! FileType markdown set syntax=markdown

" recognise different kinds of comments
autocmd FileType python,sh,ruby,perl,yaml,conf set comments=:# commentstring=#\ %s
autocmd FileType c,cpp,java,javascript,typescript set comments=:// commentstring=//\ %s
autocmd FileType html,xml set comments=s:<!--,m:\ \,e:--> commentstring=<!--\ %s\ -->

" set config files as sh files
autocmd BufRead,BufNewFile *.conf set filetype=sh

" enable spellchecking for .txt/.md files
autocmd FileType markdown,text set spell spelllang=en_us

" omnicompletion
filetype plugin indent on
if has("autocmd") && exists("+omnifunc")
autocmd Filetype *
        \	if &omnifunc == "" |
        \		setlocal omnifunc=syntaxcomplete#Complete |
        \	endif
endif

autocmd FileType sql setlocal omnifunc=sqlcomplete#Complete
autocmd FileType python setlocal omnifunc=python3complete#Complete
autocmd FileType c setlocal omnifunc=ccomplete#Complete
autocmd FileType cpp setlocal omnifunc=cppcomplete#Complete
autocmd FileType java setlocal omnifunc=javacomplete#Complete
autocmd FileType javascript setlocal omnifunc=javascriptcomplete#CompleteJS
autocmd FileType html,xhtml setlocal omnifunc=htmlcomplete#CompleteTags
autocmd FileType xml setlocal omnifunc=xmlcomplete#CompleteTags
autocmd FileType css setlocal omnifunc=csscomplete#CompleteCSS
autocmd FileType php setlocal omnifunc=phpcomplete#CompletePHP

" Auto-trigger completion based on file type
autocmd InsertCharPre * if v:char =~ '\w' && strlen(getline('.')) >= 3 
        \|    if &ft =~# 'text\|markdown'
        \|        call feedkeys("\<C-X>\<C-K>", 'n')
        \|    elseif &omnifunc != ''
        \|        call feedkeys("\<C-X>\<C-O>", 'n')
        \|    else 
        \|        call feedkeys("\<C-X>\<C-N>", 'n')
        \|    endif
        \|    endif

" Only use dictionary for .txt .md .doc file types
autocmd BufRead,BufNewFile *.txt set filetype=text
autocmd FileType text,markdown setlocal complete+=k
autocmd FileType * if &ft !~# 'text\|markdown' | setlocal complete-=k | endif


" Persistent settings
autocmd bufwritepost * silent! mkview
autocmd bufreadpost * silent! loadview

" Snippets
augroup SnippetLoader
  autocmd!
  autocmd FileType * call LoadSnippets()
augroup END


