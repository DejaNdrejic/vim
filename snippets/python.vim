if !exists('b:snippets') | let b:snippets = {} | endif
let b:snippets = {
      \ 'ifm': "if __name__ == '__main__':\n\e",
      \ 'pdb': "import pdb; pdb.set_trace()",
      \ 'def': "def ():\n\eO",
      \ }
