if !exists('b:snippets') | let b:snippets = {} | endif
let b:snippets = {
      \ 'fun': "function () {\n\t\n}\e2kei",
      \ 'log': "console.log();",
      \ 'afun': "() => {\n\t\n}"
      \ }
let b:snippets['rfc'] = "function Component() {\<CR>\<Tab>return (\<CR>\<Tab>\<Tab><div>\<CR>\<Tab>\<Tab>\<Tab>\<CR>\<Tab>\<Tab></div>\<CR>\<Tab>);\<CR>}\<Esc>4k$"
let b:snippets['us'] = "const [, set] = useState()\<Esc>F[li"
