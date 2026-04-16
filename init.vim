


set nocompatible            " disable compatibility to old-time vi
set showmatch               " show matching 
set ignorecase              " case insensitive 
set mouse=v                 " middle-click paste with 
set hlsearch                " highlight search 
set incsearch               " incremental search
set tabstop=4               " number of columns occupied by a tab 
set softtabstop=4           " see multiple spaces as tabstops so <BS> does the right thing
set expandtab               " converts tabs to white space
set shiftwidth=4            " width for autoindents
set autoindent              " indent a new line the same amount as the line just typed
set number                  " add line numbers
set wildmode=longest,list   " get bash-like tab completions
set cc=80                  " set an 80 column border for good coding style
filetype plugin indent on   "allow auto-indenting depending on file type
syntax on                   " syntax highlighting
set mouse=a                 " enable mouse click
set clipboard=unnamedplus   " using system clipboard
filetype plugin on
set cursorline              " highlight current cursorline
set ttyfast
set guicursor=n-v-c-i:block


inoremap " ""<left>
inoremap ' ''<left>
inoremap ( ()<left>
inoremap [ []<left>
inoremap { {}<left>
inoremap {<CR> {<CR>}<ESC>O
inoremap {;<CR> {<CR>};<ESC>O



filetype plugin indent on "Включает определение типа файла, загрузку...
"... соответствующих ему плагинов и файлов отступов
set encoding=utf-8 "Ставит кодировку UTF-8
set nocompatible "Отключает обратную совместимость с Vi
syntax enable "Включает подсветку синтаксиса


if empty(glob('~/.local/share/nvim/site/autoload/plug.vim')) "Если vim-plug не стоит
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs "Создать директорию
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim 
  "И скачать его оттуда
  "А после прогнать команду PlugInstall, о которой мы сейчас поговорим
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif



call plug#begin('~/.vim/bundle')
    Plug 'projekt0n/github-nvim-theme'
    Plug 'ErichDonGubler/vim-sublime-monokai'
    Plug 'vim-airline/vim-airline'
    Plug 'lervag/vimtex'

call plug#end()

""let g:airline_powerline_fonts = 1 "Включить поддержку Powerline шрифтов
""let g:airline#extensions#keymap#enabled = 0 "Не показывать текущий маппинг
""let g:Powerline_symbols='unicode' "Поддержка unicode
""let g:airline#extensions#xkblayout#enabled = 0 "Про это позже расскажу



colorscheme github_dark_dimmed


let g:tex_flavor = 'latex' "Уточняем какой Тех

"Отключаем автоматическое открытие окна Quickfix
let g:vimtex_quickfix_mode = 0

let g:vimtex_view_method = 'zathura'
