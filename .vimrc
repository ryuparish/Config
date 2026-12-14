set nocompatible              " be iMproved, required
filetype off                  " required


filetype plugin indent on 


" My personal vim configuration
syntax on
set tabstop=2
set shiftwidth=2
set expandtab
imap ii <Esc>
map <ENTER> o<esc>
set ai
set hlsearch
set ruler
set nofixendofline
highlight Comment ctermfg=green

" Show the full file path on the bottom line of the window in a vim window
set laststatus=2 " Always show the statusline -> 2
set statusline+=%F\ %l\:%c " Show the full file path on statusline and line and column number

" Copy yanks to system clipboard via OSC 52 (works over SSH and nested tmux)
function! s:Osc52Copy(text) abort
  if empty(a:text)
    return
  endif
  let l:b64 = system('base64 | tr -d "\r\n"', a:text)
  let l:seq = "\x1b]52;c;" . l:b64 . "\x07"
  if !empty($TMUX)
    let l:seq = "\x1bPtmux;\x1b" . l:seq . "\x1b\\"
  endif
  if exists('*echoraw')
    call echoraw(l:seq)
  else
    call writefile([l:seq], '/dev/tty', 'b')
  endif
endfunction

augroup Osc52Yank
  autocmd!
  autocmd TextYankPost * if v:event.operator ==# 'y' | call s:Osc52Copy(join(v:event.regcontents, "\n")) | endif
augroup END
