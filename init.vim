if exists('g:vscode')
  source "vscode.vim"
else
  source $HOME/.vim/function.vim

  for file in split(glob('$HOME/.vim/config/*.vim'), '\n')
      exe 'source' file
  endfor

  autocmd BufNewFile,BufRead *
    \ if getline(1) =~ '$ANSIBLE_VAULT;.*;AES256'     |
    \   execute '%! ansible-vault decrypt --output -' |
    \ endif
endif

