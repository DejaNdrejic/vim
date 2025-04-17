if !exists('b:snippets') | let b:snippets = {} | endif
let b:snippets = {
      \ 'table': "<table>\n<thead>\n<tr>\n<th></th>\n</tr>\n</thead>\n<tbody>\n<tr>\n<td></td>\n</tr>\n</tbody>\n</table>",
      \ 'form': "<form action=\"\" method=\"post\">\n<label for=\"\">Label:</label>\n<input type=\"text\" id=\"\" name=\"\">\n<button type=\"submit\">Submit</button>\n</form>"
      \ }
