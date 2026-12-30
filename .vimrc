set fileencodings=utf-8,euc-jp,cp932
set encoding=utf-8
set title
set tabstop=2
set smartindent

set expandtab
set shiftwidth=2
set softtabstop=2

filetype plugin indent on
syntax enable

set laststatus=2

nnoremap k gk
nnoremap j gj
nnoremap <Up> gk
nnoremap <Down> gj

noremap <C-a> <Home>
noremap <C-b> <Left>
noremap <C-d> <Del>
noremap <C-e> <End>
noremap <C-f> <Right>
cnoremap <C-k> <C-\>e getcmdpos() == 1 ? '' : getcmdline()[:getcmdpos()-2]<CR>
noremap <C-n> <Down>
noremap <C-p> <Up>

inoremap <C-a> <Home>
inoremap <C-b> <Left>
inoremap <c-d> <Del>
inoremap <C-e> <End>
inoremap <C-f> <Right>
inoremap <expr> <C-k> col('.') < col('$') ? '<C-o>D' : ''
inoremap <C-n> <Down>
inoremap <C-p> <Up>


" 行番号を表示
set number

" command-line completion
set wildmenu
set wildmode=list:longest

set incsearch
set hlsearch
set ignorecase
set smartcase
nnoremap <silent> <C-l> :<C-u>nohlsearch<CR><C-l>

" <LEADER> 　を指定
let g:mapleader = ","

" .vimrcの適用
nnoremap <LEADER>rv :<C-u>source $MYVIMRC<CR>
