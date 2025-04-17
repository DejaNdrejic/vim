" Load YouCompleteMe plugin
set runtimepath+=~/.vim/plugins/YouCompleteMe

" YCM specific config
let g:ycm_autoclose_preview_window_after_completion = 1
let g:ycm_key_invoke_completion = '<C-Space>'
let g:ycm_key_list_select_completion = ['<Tab>', '<Down>']
let g:ycm_key_list_previous_completion = ['<S-Tab>', '<Up>']
let g:ycm_auto_trigger = 1
let g:ycm_min_num_of_chars_for_completion = 2
let g:ycm_max_num_candidates = 20
let g:ycm_use_tern_for_javascript = 0
let g:ycm_tsserver_binary_path = 'tsserver'
let g:ycm_enable_snippet_completion = 0
let g:ycm_auto_hover = ''
let g:ycm_confirm_extra_conf = 0
let g:ycm_complete_in_strings = 1
let g:ycm_complete_in_comments = 1
let g:ycm_semantic_triggers = {
  \ 'python': ['re!\.', 'import '],
  \ 'java,c,cpp': ['re!\.', '->', '::'],
  \ 'javascript,typescript': ['re!\.', ':'],
  \ 'sh': ['$', '`', '$(', '`(']
  \ }


