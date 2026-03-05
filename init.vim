let mapleader=","

"set tags=$HOME/workspace/tags
" Call DirenvExport on your demand
let g:direnv_auto = 1
" split vertically
let g:direnv_edit_mode = 'vsplit'
let g:direnv_silent_load = 0

nmap <F8> :TagbarToggle<CR>

"CUSTOM MACROS
"open vimrc file
nmap <leader>v :split $MYVIMRC<CR>
"set directory to current file
nmap <leader>w :cd %:p:h<CR>

" let control direction change window pane
map <C-j> <C-W>j
map <C-h> <C-W>h
map <C-k> <C-W>k
map <C-l> <C-W>l

"Other settings
syntax enable
set number
set ruler
set spell
set smartindent
set showcmd
set undofile
set backup
set backupcopy
set fsync
"reload file when changed outside vim
set autoread
" update git symbols faster
set updatetime=500
" use spaces for tabs
set tabstop=4
set shiftwidth=4
set expandtab
set list
"show file name
set laststatus=2
"Remove swap files
set cmdheight=2
"Dont pass messages to other menu
set shortmess+=c
"merge sign and number column
set signcolumn=number
set autochdir
set colorcolumn=100
set cursorline
set hlsearch
set incsearch
set showmatch
set notermguicolors
colorscheme solarized

"swp file management
set backupdir=~/.config/nvim/backup//
set directory=~/.config/nvim/swap//
set undodir=~/.config/nvim/undo//

call plug#begin()
Plug 'junegunn/fzf'
Plug 'airblade/vim-gitgutter'
Plug 'preservim/tagbar'
"Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug']}
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }
Plug 'tpope/vim-vinegar'
Plug 'neovim/nvim-lspconfig'
Plug 'sindrets/diffview.nvim'
call plug#end()

highlight SignColumn      ctermbg=None
"highlight Normal          ctermbg=None
highlight GitGutterAdd    ctermbg=None
highlight GitGutterChange ctermbg=None
highlight GitGutterDelete ctermbg=None

map <F5> :%s/\s\+$//<CR>


function Blame()
        let s:filename = expand('%')
        let s:lineNum = line('.')
        let foo = system("git blame " . s:filename . " -L " . s:lineNum . "," . s:lineNum)
        echo foo
endfunction

function! AlignEqualsToColumn(column)
  " Save the visual selection range
  let l:start = line("'<")
  let l:end = line("'>")
  let l:target_col = a:column

  " Loop through the lines to find the max length of left-hand sides (LHS)
  let l:max_lhs = 0
  for lnum in range(l:start, l:end)
    let line = getline(lnum)
    if line =~ '='
      let lhs = matchstr(line, '^\s*\zs[^=]*\S\ze\s*=')
      let lhs = substitute(lhs, '\s*$', '', '') " strip trailing spaces
      let l:max_lhs = max([l:max_lhs, strlen(lhs)])
    endif
  endfor

 " Align each line
  for lnum in range(l:start, l:end)
    let line = getline(lnum)
    if line =~ '='
      let indent = matchstr(line, '^\s*') " preserve leading whitespace
      let lhs = matchstr(line, '^\s*\zs[^=]*\S\ze\s*=')
      let rhs = matchstr(line, '=\s*\zs.*$')
      let lhs = substitute(lhs, '\s*$', '', '')

      " Calculate space to align to target column from start of line
      let spacing = repeat(' ', l:target_col - len(indent) - strlen(lhs))
      call setline(lnum, indent . lhs . spacing . ' = ' . rhs)
    endif
  endfor
endfunction

command Blame call Blame()

let g:skip_quickfix_auto_jump = 1
autocmd QuickFixCmdPost [^l]* nested cwindow
"autocmd QuickFixCmdPost [^l]* wincmd J
"autocmd QuickFixCmdPost    l* nested lwindow

function OpenMarkdownPreview (url)
   execute "silent ! firefox --new-window " . a:url
endfunction

" Additions (bright green background)
highlight DiffAdd    ctermfg=7 ctermbg=22 guibg=#335533 guifg=#ffffff

" Deletions (dark red background)
highlight DiffDelete ctermfg=7 ctermbg=52 guibg=#553333 guifg=#ffffff

" Changes (blue/purple)
highlight DiffChange ctermfg=7 ctermbg=20 guibg=#444477 guifg=#ffffff

" Text inside changes (bright blue)
highlight DiffText   ctermfg=7 ctermbg=166 guibg=#005f87 guifg=#ffffff


"Notes
"ctags -R *
"
lua << EOF
vim.api.nvim_set_keymap('n', '<leader>ca', '<cmd>lua vim.lsp.buf.code_action()<CR>', { noremap = true, silent = true })
require'lspconfig'.clangd.setup({
  filetypes = { "c", "cpp", "objc", "objcpp", "cuda" }, -- Exclude "proto",
})

EOF
