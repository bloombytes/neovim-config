" Basic Settings
" ~~~~~~~~~~~~~~~

" Clipboard integration
set clipboard=unnamedplus

" Completion menu behavior
set completeopt=noinsert,menuone,noselect

" Visual enhancements
set cursorline
set number
set norelativenumber
set cc=80
set title
set scrolloff=8
set sidescrolloff=8
set signcolumn=yes

" Editing behavior
set hidden
set autoindent
set smartindent
set mouse=a
set inccommand=split
set expandtab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set smarttab

" Search
set ignorecase
set smartcase
set hlsearch
set incsearch

" Window behavior
set splitbelow splitright

" Performance
set ttyfast
set updatetime=300
set timeoutlen=500
set ttimeoutlen=10

" Persistent undo
set undofile
set undodir=~/.config/nvim/undo
set undolevels=1000
set undoreload=10000

" Backup and swap
set noswapfile
set backup
set backupdir=~/.config/nvim/backup
set writebackup

" File type detection
filetype plugin indent on
syntax on

" Interface
set wildmenu
set wildmode=longest:full,full
set spell
set noshowmode

" Auto-remove trailing whitespace
autocmd BufWritePre * :%s/\s\+$//e

" Plugin Management
" ~~~~~~~~~~~~~~~~~~

call plug#begin(has('nvim') ? stdpath('data') . '/plugged' : '~/.vim/plugged')

" Color scheme
Plug 'morhetz/gruvbox'

" Status line and interface
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'ryanoasis/vim-devicons'

" File management
Plug 'scrooloose/nerdtree'

" Code editing
Plug 'scrooloose/nerdcommenter'
Plug 'jiangmiao/auto-pairs'
Plug 'sheerun/vim-polyglot'

" Code intelligence
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" Git integration
Plug 'tpope/vim-fugitive'

call plug#end()

" Plugin Configuration
" ~~~~~~~~~~~~~~~~~~~~~

" Color scheme
colorscheme jazz
set background=light

" Airline
let g:airline_solarized_bg='light'
let g:airline_powerline_fonts=1
let g:airline#extensions#tabline#enabled=1
let g:airline#extensions#tabline#left_sep=' '
let g:airline#extensions#tabline#left_alt_sep='|'
let g:airline#extensions#tabline#formatter='unique_tail'

" Custom airline colors to match Jazz theme
let g:airline_theme_patch_func = 'AirlineThemePatch'
function! AirlineThemePatch(palette)
  let s:darker_grey = ['#3f3f3f', '#dddbd8', 237, 253]
  let s:light_grey = ['#878b91', '#e8e7e6', 102, 254]

  let a:palette.normal.airline_c = s:darker_grey
  let a:palette.insert.airline_c = s:darker_grey
  let a:palette.visual.airline_c = s:darker_grey
  let a:palette.replace.airline_c = s:darker_grey

  let a:palette.tabline = get(a:palette, 'tabline', {})
  let a:palette.tabline.airline_tabfill = s:darker_grey
  let a:palette.tabline.airline_tab = s:light_grey
endfunction

" NERDTree
let NERDTreeQuitOnOpen=1
let NERDTreeShowHidden=1

" CoC.nvim
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

inoremap <silent><expr> <c-space> coc#refresh()

nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)

nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

nnoremap <silent> K :call ShowDocumentation()<CR>

function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

autocmd CursorHold * silent call CocActionAsync('highlight')

nmap <leader>rn <Plug>(coc-rename)

xmap <leader>f  <Plug>(coc-format-selected)
nmap <leader>f  <Plug>(coc-format-selected)

" Key Mappings
" ~~~~~~~~~~~~~

let mapleader = ","

nnoremap <leader>n :NERDTreeToggle<CR>
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader><space> :nohlsearch<CR>

inoremap jk <Esc>
inoremap kj <Esc>

tnoremap <Esc> <C-\><C-n>
tnoremap <C-[> <C-\><C-n>

nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

nnoremap <M-h> :vertical resize -2<CR>
nnoremap <M-l> :vertical resize +2<CR>
nnoremap <M-k> :resize +2<CR>
nnoremap <M-j> :resize -2<CR>

nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>
nnoremap <leader>bd :bdelete<CR>

vnoremap < <gv
vnoremap > >gv

vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

vnoremap p "_dP

nnoremap J mzJ`z
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzzzv
nnoremap N Nzzzv

nnoremap <leader>wq :wq<CR>
nnoremap <leader>wa :wa<CR>
nnoremap <leader>qa :qa<CR>

" Custom Commands
" ~~~~~~~~~~~~~~~~

function! BackupAndSave(bang)
  let l:filename = expand('%:p')
  let l:backup = l:filename . '.bak'

  if filereadable(l:filename)
    if filereadable(l:backup)
      let l:timestamp = strftime('%Y-%m-%d_%H-%M-%S')
      let l:backup = l:filename . '.bak_' . l:timestamp
      call system('cp ' . shellescape(l:filename) . ' ' . shellescape(l:backup))
      echo 'Timestamped backup created: ' . l:backup
    else
      call system('cp ' . shellescape(l:filename) . ' ' . shellescape(l:backup))
      echo 'New backup created: ' . l:backup
    endif
  endif

  if a:bang
    write!
    quit!
  else
    write
    quit
  endif
endfunction

command! -bang Qb call BackupAndSave(<bang>0)
command! -bang QB call BackupAndSave(<bang>0)
cnoreabbrev qb Qb
cnoreabbrev qb! Qb!

nnoremap <leader>qb :Qb<CR>
