#!/usr/bin/env bash
exec nvim \
  -c "autocmd BufEnter <buffer> setlocal bufhidden=wipe" \
  -c "nnoremap <buffer> ZZ <cmd>qa!<CR>" \
  -c "nnoremap <buffer> <leader>q <cmd>qa!<CR>" \
  -c "normal! G" \
  "$@"
