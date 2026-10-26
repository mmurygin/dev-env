"------------------------------------------------------------
" Plugins
"------------------------------------------------------------
" Enable ALE's async, as-you-type completion. This MUST be set before ALE is
" loaded (before the plug#begin/plug#end block below), otherwise ALE never
" registers the completion autocmds.
let g:ale_completion_enabled = 1

" The cursor settings below have the same constraint: ale#events#Init() decides
" at load time which CursorMoved autocmds to register, so setting them after
" plug#end() leaves the message under the cursor refreshing only on the next
" lint run instead of on every cursor move.
"
" Full messages go to a floating popup (g:ale_cursor_detail, configured in the
" ALE section further down). Virtual text stays as the short end-of-line hint;
" set it to 'disabled' to drop it entirely. The truncated command-line echo is
" off, so vim-go's g:go_auto_type_info keeps the command line to itself.
let g:ale_cursor_detail = 1
let g:ale_echo_cursor = 0
let g:ale_virtualtext_cursor = 'current'
let g:ale_close_preview_on_insert = 1

call plug#begin()

" Usefull utils
Plug 'preservim/nerdtree'               " File tree explorer
Plug 'davidhalter/jedi-vim'
Plug 'ervandew/supertab'
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'tpope/vim-eunuch'
Plug 'tpope/vim-commentary'            " gcc to comment line, gc in visual
Plug 'airblade/vim-gitgutter'           " Git diff in gutter
Plug 'dhruvasagar/vim-table-mode'
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && npx --yes yarn install' }

" Styles
Plug 'mhartington/oceanic-next'

" Syntax check
Plug 'dense-analysis/ale'

" Terraform plugins
Plug 'hashivim/vim-terraform'
Plug 'juliosueiras/vim-terraform-completion'
Plug 'hashivim/vim-packer'

" Python
Plug 'mustache/vim-mustache-handlebars'
Plug 'vim-scripts/indentpython.vim'

" Yaml
Plug 'stephpy/vim-yaml'

" Go
Plug 'fatih/vim-go', { 'do': ':GoInstallBinaries' }
Plug 'AndrewRadev/splitjoin.vim'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" Perl
Plug 'vim-perl/vim-perl', { 'for': 'perl', 'do': 'make clean carp dancer highlight-all-pragmas moose test-more try-tiny' }

" node
Plug 'moll/vim-node'

" Java
Plug 'uiiaoo/java-syntax.vim'

" Other
Plug 'rodjek/vim-puppet'

call plug#end()

"------------------------------------------------------------
" General from Fatih-Go
"------------------------------------------------------------
set nocompatible                " Enables us Vim specific features
filetype off                    " Reset filetype detection first ...
filetype plugin indent on       " ... and enable filetype detection
set ttyfast                     " Indicate fast terminal conn for faster redraw
set ttymouse=xterm2             " Indicate terminal type for mouse codes
set ttyscroll=3                 " Speedup scrolling
" set laststatus=2                " Show status line always
set encoding=utf-8              " Set default encoding to UTF-8
set autoread                    " Automatically read changed files
set autoindent                  " Enabile Autoindent

" Allow backspacing over autoindent, line breaks and start of insert action
set backspace=indent,eol,start  " Makes backspace key more powerful.

set incsearch                   " Shows the match while typing
set hlsearch                    " Highlight found searches
set noerrorbells                " No beeps
set number                      " Show line numbers
set showcmd                     " Show me what I'm typing
set noswapfile                  " Don't use swapfile
set nobackup                    " Don't create annoying backup files
set splitright                  " Vertical windows should be split to right
set splitbelow                  " Horizontal windows should split to bottom
set autowrite                   " Automatically save before :next, :make etc.

" 'hidden' option - allows you to re-use the same
" window and switch from an unsaved buffer without saving it first. Also allows
" you to keep an undo history for multiple files when re-using the same window
" in this way. Note that using persistent undo also lets you undo in multiple
" files even in the same window, but is less efficient and is actually designed
" for keeping undo history after closing Vim entirely. Vim will complain if you
" try to quit without saving, and swap files will keep you safe if your computer
" crashes.
set hidden                      " Buffer should still exist if window is closed

set fileformats=unix,dos,mac    " Prefer Unix over Windows over OS 9 formats
" set noshowmatch                 " Do not show matching brackets by flickering
" set noshowmode                  " We show the mode with airline or lightline
set ignorecase                  " Search case insensitive...
set smartcase                   " ... but not it begins with upper case
set completeopt=menu,menuone    " Show popup menu, even if there is one entry
set pumheight=10                " Completion window max size
set nocursorcolumn              " Do not highlight column (speeds up highlighting)
set nocursorline                " Do not highlight cursor (speeds up highlighting)
set lazyredraw                  " Wait to redraw
set updatetime=300              " Faster CursorHold events
set signcolumn=yes              " Always show sign column

" Enable to copy to clipboard for operations like yank, delete, change and put
" http://stackoverflow.com/questions/20186975/vim-mac-how-to-copy-to-clipboard-without-pbcopy
if has('unnamedplus')
  set clipboard^=unnamed
  set clipboard^=unnamedplus
endif

" This enables us to undo files even if you exit Vim.
if has('persistent_undo')
  set undofile
  set undodir=~/.config/vim/tmp/undo//
endif

"------------------------------------------------------------
" My Configs
"------------------------------------------------------------
colorscheme OceanicNext
set autowriteall
set wildmenu

" Stop certain movements from always going to the first character of a line.
" While this behaviour deviates from that of Vi, it does what most users
" coming from other editors would expect.
set nostartofline

" Instead of failing a command because of unsaved changes, instead raise a
" dialogue asking if you wish to save changed files.
set confirm

" set leader to ,
let mapleader = ','

" Indentation settings for using 4 spaces instead of tabs.
" Do not change 'tabstop' from its default value of 8 with this setup.
set tabstop=4 softtabstop=0 expandtab shiftwidth=4 smarttab

set cursorline
hi cursorline term=bold cterm=bold  guibg=Grey40

set scrolloff=10
highlight LineNr term=bold cterm=NONE ctermfg=DarkGrey ctermbg=NONE gui=NONE guifg=DarkGrey guibg=NONE

" copy paste between terminals
autocmd BufWritePre * %s/\s\+$//e

" yaml syntax for *.jinja files
au BufNewFile,BufRead *.jinja set filetype=yaml
au BufNewFile,BufRead *.yml set filetype=yaml

" go html templates
au BufNewFile,BufRead *.tmpl setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2
au BufNewFile,BufRead *.json setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2

" toogle paste mode
set pastetoggle=<F2>

" fzf configuration - ignore external package directories
let $FZF_DEFAULT_COMMAND = 'find . -type f -not -path "*/\.git/*" -not -path "*/node_modules/*" -not -path "*/.venv/*" -not -path "*/venv/*" -not -path "*/vendor/*" -not -path "*/target/*" -not -path "*/dist/*" -not -path "*/build/*" -not -path "*/__pycache__/*" -not -path "*/.tox/*" -not -path "*/.pytest_cache/*" -not -path "*/.mypy_cache/*" -not -path "*/.uv/*" -not -name "*.pyc"'

" fzf mappings
nnoremap <C-p> :Files<CR>
nnoremap <leader>f :Files<CR>
nnoremap <leader>g :Rg<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>h :History<CR>
nnoremap <leader>l :Lines<CR>

" Window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Buffer navigation
nnoremap <leader>n :bnext<CR>
nnoremap <leader>p :bprevious<CR>

set wildignore+=*/tmp/*,*.so,*.swp,*.zip

"------------------------------------------------------------
" NERDTree Configuration
"------------------------------------------------------------
" Toggle NERDTree with Ctrl+t
nnoremap <C-t> :NERDTreeToggle<CR>

" Find current file in NERDTree
nnoremap <leader>tf :NERDTreeFind<CR>

" Show hidden files by default
let NERDTreeShowHidden=1

" Close vim if only NERDTree is left open
autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif

" Ignore common directories and files
let NERDTreeIgnore=['\.pyc$', '__pycache__', '\.git$', 'node_modules', '\.venv', 'venv', 'vendor', 'target', 'dist', 'build', '\.tox', '\.pytest_cache', '\.mypy_cache', '\.uv']

" Better default width
let NERDTreeWinSize=25

" Show line numbers in NERDTree
let NERDTreeShowLineNumbers=0
let NERDTreeRelativeLineNumbers=0

" Fold/Unfold
set foldmethod=indent
set foldlevel=99
nnoremap <space> za

" run current file
nnoremap <F9> :!%:p

" ale highlights
highlight ALEError ctermbg=none cterm=underline
highlight ALEWarning ctermbg=none cterm=underline

" Configure error/warning signs in the gutter
let g:ale_sign_error = '✗'
let g:ale_sign_warning = '⚠'

" Set specific colors for the signs
highlight ALEErrorSign ctermfg=red ctermbg=none
highlight ALEWarningSign ctermfg=yellow ctermbg=none

" Enable highlighting for errors and warnings
let g:ale_set_highlights = 1

" Set virtual text format (g:ale_virtualtext_cursor lives at the top of this
" file, it has to be set before ALE loads)
let g:ale_virtualtext_prefix = '❯ '

" Show the full problem message in a floating popup at the cursor. Virtual text
" is clipped at the window edge, so the popup is the only place a long
" golangci-lint or gopls message is readable in full. g:ale_floating_preview
" covers both :ALEDetail and hover output.
let g:ale_hover_cursor = 1
let g:ale_floating_preview = 1
let g:ale_floating_window_border = ['│', '─', '╭', '╮', '╯', '╰', '│', '─']
" Wrap long messages instead of letting the popup stretch across the screen.
let g:ale_floating_preview_popup_opts = {'maxwidth': 80}

"------------------------------------------------------------
" Golang Configs
"------------------------------------------------------------
" advanced syntax highligh
let g:go_highlight_types = 1
let g:go_highlight_fields = 1
let g:go_highlight_functions = 1
let g:go_highlight_function_calls = 1
let g:go_highlight_operators = 1
let g:go_highlight_extra_types = 1
let g:go_highlight_build_constraints = 1
let g:go_highlight_generate_tags = 1
let g:go_highlight_variable_declarations = 1
let g:go_highlight_variable_assignments = 1

" gopls integration
let g:go_def_mode = 'gopls'
let g:go_info_mode = 'gopls'
let g:go_referrers_mode = 'gopls'
autocmd BufNewFile,BufRead *.go setlocal noexpandtab tabstop=4 shiftwidth=4

" keyboard shortcuts
autocmd FileType go nmap <leader>r <Plug>(go-referrers)
autocmd FileType go nmap gr <Plug>(go-rename)
autocmd FileType go nmap <leader>t  <Plug>(go-test)
autocmd FileType go nmap <leader>i  <Plug>(go-implements)
autocmd FileType go nmap <leader>a <Plug>(go-alternate-edit)
autocmd FileType go nmap <leader>d <Plug>(go-def)
autocmd FileType go nmap gD <Plug>(go-def-stack)
autocmd FileType go nmap <leader>v <Plug>(go-def-vertical)
autocmd FileType go nmap <leader>e <Plug>(go-iferr)
autocmd FileType go nmap <leader>s <Plug>(go-implements)
autocmd FileType go nmap <leader>cc <Plug>(go-coverage-toggle)

" map <C-n> :cnext<CR>
nnoremap <leader>c :cclose<CR>
nnoremap <C-c> :cclose<CR>
nnoremap <C-n> :cnext<CR>
nnoremap <C-m> :cprevious<CR>

" run :GoBuild or :GoTestCompile based on the go file
function! s:build_go_files()
  let l:file = expand('%')
  if l:file =~# '^\f\+_test\.go$'
    call go#test#Test(0, 1)
  elseif l:file =~# '^\f\+\.go$'
    call go#cmd#Build(0)
  endif
endfunction
autocmd FileType go nmap <leader>b :<C-u>call <SID>build_go_files()<CR>

" Automatically get signature/type info for object under cursor
let g:go_auto_type_info = 1

let g:go_metalinter_enabled = []
let g:go_metalinter_autosave = 0
let g:go_metalinter_command = ''

let g:ale_go_golangci_lint_package = 1

let g:go_fmt_command = "goimports"
let g:go_list_type = "quickfix"


"------------------------------------------------------------
" Quickfix window height for :GoImplements, :GoReferrers, etc.
"------------------------------------------------------------
" vim-go has no max-height option: g:go_list_height is a fixed height, and its
" default (0) fits the window to the item count but hardcodes a 10-line cap.
" So keep the fit-to-content behaviour and raise the cap to 20 ourselves.
let g:go_list_height = 0

" Number of screen rows the quickfix list needs, capped at a:max. Entries wider
" than the window wrap onto extra rows, so counting buffer lines is not enough:
" the text area is winwidth() minus 'textoff' (the number + sign columns).
function! s:QuickfixHeight(max) abort
  if !&wrap
    return min([line('$'), a:max])
  endif
  let l:width = winwidth(0) - getwininfo(win_getid())[0].textoff
  if l:width < 1
    return min([line('$'), a:max])
  endif
  let l:rows = 0
  for l:lnum in range(1, line('$'))
    let l:rows += max([1, (strdisplaywidth(getline(l:lnum)) + l:width - 1) / l:width])
    if l:rows >= a:max
      return a:max
    endif
  endfor
  return max([l:rows, 1])
endfunction

autocmd FileType qf execute 'resize' s:QuickfixHeight(20)

" Don't leave the quickfix list behind when the file it belongs to goes away:
" closing a normal window closes the quickfix window with it, and a quickfix
" window that ends up being the last one quits instead of lingering alone.
autocmd QuitPre * if empty(&buftype) | cclose | endif
autocmd WinEnter * if winnr('$') == 1 && &buftype ==# 'quickfix' | quit | endif

au BufRead,BufNewFile *.gohtml set filetype=gohtmltmpl

"------------------------------------------------------------
" Autocompletion + snippets
"------------------------------------------------------------
" jedi-vim configuration
let g:jedi#completions_enabled = 1
let g:jedi#popup_on_dot = 1
let g:jedi#use_tabs_not_buffers = 0

" Neither of jedi's own display modes is readable on an overloaded call. Mode 1
" writes each signature into the buffer line above the call, overwriting the
" code already there -- jedi_vim.py admits it: "call signatures are
" unfortunately written to the buffer", "reaaaaally a hack". Mode 2 puts one
" line on the command line and ellipsises everything past &columns.
" defaultdict() resolves to seven overloads of ~110 characters, so mode 1
" clobbers seven lines and mode 2 shows almost nothing.
"
" 0 stops jedi#configure_call_signatures() from being called at all (see
" ftplugin/python/jedi.vim), leaving the buffer alone. The signatures are
" rendered in a popup further down instead.
let g:jedi#show_call_signatures = 0

" jedi-vim shortcuts (defaults, listed for reference)
" <leader>d - go to definition
" <leader>g - go to assignment
" <leader>r - rename (default)
" <leader>n - show usages
" K - show documentation

" Add gr as alias for rename
let g:jedi#rename_command = '<leader>r'
autocmd FileType python nmap <buffer> gr <leader>r

"------------------------------------------------------------
" Python call signatures in a popup
"------------------------------------------------------------
" Replacement for g:jedi#show_call_signatures, see the note above. jedi returns
" perfectly good data; only jedi-vim's two ways of displaying it are unusable,
" so ask jedi directly and put the result in a popup that wraps.
let s:jedi_sig_popup = 0

" The parameter the cursor is currently inside of.
highlight default link JediSignatureActive Todo

" Signatures at the cursor as [[rendered signature, active parameter], ...].
" The Python side is loaded on first use, so a Vim started on anything other
" than Python does not pay for initialising the interpreter.
function! s:JediSignatureLines() abort
  if !exists('s:jedi_sig_python_loaded')
    if !jedi#init_python()
      return []
    endif

    python3 << trim ENDPY
      import jedi_vim


      def _jedi_signature_lines():
          lines = []
          seen = set()

          for sig in jedi_vim.get_script().get_signatures(*jedi_vim.get_pos()):
              # Descriptions look like `param name`, the same cleanup
              # jedi_vim.show_call_signatures() does.
              params = [p.description.replace('\n', '').replace('param ', '', 1)
                        for p in sig.params]
              text = '%s(%s)' % (sig.name, ', '.join(params))

              # Overloads often render identically once annotations are
              # stripped; showing the same line twice helps nobody.
              if text in seen:
                  continue

              seen.add(text)
              active = ''

              if sig.index is not None and sig.index < len(params):
                  active = params[sig.index]

              lines.append([text, active])

          return lines
    ENDPY

    let s:jedi_sig_python_loaded = 1
  endif

  return py3eval('_jedi_signature_lines()')
endfunction

function! s:JediSignatureClose() abort
  if s:jedi_sig_popup
    call popup_close(s:jedi_sig_popup)
    let s:jedi_sig_popup = 0
  endif
endfunction

function! s:JediSignatureShow() abort
  let l:signatures = s:JediSignatureLines()

  call s:JediSignatureClose()

  if empty(l:signatures)
    return
  endif

  " Anchored to the left edge rather than the cursor column: a popup starting
  " at the cursor only gets &columns minus the indent to wrap in, and the extra
  " wrapping makes it taller than the code it covers.
  "
  " Borderchars are popup_create's order (top, right, bottom, left, then the
  " four corners), matching the ALE popups configured further up.
  let s:jedi_sig_popup = popup_create(map(copy(l:signatures), 'v:val[0]'), {
  \   'line': 'cursor+1',
  \   'col': 1,
  \   'wrap': v:true,
  \   'maxwidth': max([20, &columns - 4]),
  \   'maxheight': 12,
  \   'padding': [0, 1, 0, 1],
  \   'border': [],
  \   'borderchars': ['─', '│', '─', '│', '╭', '╮', '╯', '╰'],
  \   'zindex': 1000,
  \})

  " Highlight whichever parameter the cursor sits in. Overloads can disagree
  " about what that is, so every candidate gets a match.
  for l:active in uniq(sort(filter(map(copy(l:signatures), 'v:val[1]'), '!empty(v:val)')))
    call win_execute(s:jedi_sig_popup,
    \   'syntax match JediSignatureActive /\V' . escape(l:active, '\/') . '/')
  endfor
endfunction

function! s:JediSignatureUpdate() abort
  " The completion menu is drawn at the cursor too, and would be covered.
  if mode() =~# '^i' && !pumvisible()
    call s:JediSignatureShow()
  endif
endfunction

" CursorHoldI fires 'updatetime' (300ms) after typing stops, which is also what
" keeps jedi from being queried on every keystroke.
function! s:JediSignatureInstall() abort
  augroup jedi_signature_popup
    autocmd! * <buffer>
    autocmd CursorHoldI <buffer> call s:JediSignatureUpdate()
    autocmd InsertLeave,BufLeave,WinLeave <buffer> call s:JediSignatureClose()
  augroup END
endfunction

if has('popupwin')
  autocmd FileType python call s:JediSignatureInstall()
endif

" SuperTab configuration for completion
" 'context' lets Tab use gopls omni-completion in Go files (and other LSP-backed
" filetypes) instead of plain keyword completion.
let g:SuperTabDefaultCompletionType = 'context'

" better key bindings for UltiSnipsExpandTrigger
let g:UltiSnipsExpandTrigger = "<tab>"
let g:UltiSnipsJumpForwardTrigger = "<tab>"
let g:UltiSnipsJumpBackwardTrigger = "<s-tab>"
set completeopt-=preview

" Ctrl+Space -> omni-completion via the buffer's omnifunc (gopls for Go,
" jedi for Python, etc.). If the popup is already open, keep moving down it
" instead of re-triggering. Terminal Vim delivers Ctrl+Space as <C-@> (NUL);
" GVim/MacVim send <C-Space> literally, so map both.
if has("gui_running")
  inoremap <expr> <C-Space> pumvisible() ? "\<C-n>" : "\<C-x>\<C-o>"
else
  inoremap <expr> <C-@> pumvisible() ? "\<C-n>" : "\<C-x>\<C-o>"
endif


"------------------------------------------------------------
" Python
"------------------------------------------------------------
autocmd FileType python setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4
autocmd FileType python setlocal textwidth=88
autocmd FileType python setlocal colorcolumn=88
autocmd FileType python nnoremap <buffer> <leader>t :!python3 -m pytest %<CR>

let g:ale_python_ruff_options = '--line-length=88'
let g:ale_python_black_options = '--line-length=88'
let g:ale_warn_about_trailing_whitespace = 0


let g:ale_linters = {
\   'go': ['golangci-lint', 'gopls'],
\   'java': ['eclipselsp'],
\   'python': ['ruff', 'mypy'],
\   'sh': ['shellcheck'],
\   'bash': ['shellcheck'],
\   'yaml': ['yamllint'],
\}
let g:ale_fixers = {
\   '*': ['remove_trailing_lines', 'trim_whitespace'],
\   'java': ['google_java_format'],
\   'python': ['ruff', 'isort', 'black'],
\   'sh': ['shfmt'],
\   'bash': ['shfmt'],
\}

" ALE behavior
let g:ale_fix_on_save = 1
let g:ale_lint_on_text_changed = 'normal'
let g:ale_lint_on_insert_leave = 1
let g:ale_lint_delay = 100

" ALE navigation
nmap <silent> [e <Plug>(ale_previous_wrap)
nmap <silent> ]e <Plug>(ale_next_wrap)
nnoremap <leader>af :ALEFix<CR>
" Re-open the popup for the problem under the cursor after it auto-closes
nnoremap <leader>ad :ALEDetail<CR>

" python3 << EOF
" import os
" import sys
" if 'VIRTUAL_ENV' in os.environ:
"   project_base_dir = os.environ['VIRTUAL_ENV']
"   activate_this = os.path.join(project_base_dir, 'bin/activate_this.py')
"   execfile(activate_this, dict(__file__=activate_this))
" EOF


"------------------------------------------------------------
" Shell/Bash
"------------------------------------------------------------
autocmd FileType sh,bash setlocal expandtab tabstop=2 shiftwidth=2 softtabstop=2
autocmd FileType sh,bash nnoremap <buffer> <leader>r :!bash %<CR>

" shellcheck: ignore sourcing issues, allow following sourced files
let g:ale_sh_shellcheck_options = '-x -e SC1091'
" shfmt: indent=2, binary ops may start a line, indent switch cases
let g:ale_sh_shfmt_options = '-i 2 -bn -ci'

"------------------------------------------------------------
" Java
"------------------------------------------------------------
autocmd FileType java setlocal expandtab tabstop=4 shiftwidth=4 softtabstop=4
autocmd FileType java setlocal textwidth=100
autocmd FileType java setlocal colorcolumn=100

" Eclipse JDT Language Server (jdtls) path for ALE
let g:ale_java_eclipselsp_path = $HOME . '/.local/share/jdtls'

"------------------------------------------------------------
" Terraform
"------------------------------------------------------------
" (Optional)Remove Info(Preview) window
set completeopt-=preview

" (Optional)Hide Info(Preview) window after completions
autocmd CursorMovedI * if pumvisible() == 0|pclose|endif
autocmd InsertLeave * if pumvisible() == 0|pclose|endif

" (Optional) Enable terraform plan to be include in filter
let g:syntastic_terraform_tffilter_plan = 1

" (Optional) Default: 0, enable(1)/disable(0) plugin's keymapping
let g:terraform_completion_keys = 1

" (Optional) Default: 1, enable(1)/disable(0) terraform module registry completion
let g:terraform_registry_module_completion = 1
autocmd BufWritePre *.tf :TerraformFmt
autocmd BufRead,BufNewFile *.hcl set filetype=terraform

" Puppet formatting
function! FormatCode()
  let file = expand('%:p')
  noautocmd write
  let script_file =
        \ system('git rev-parse --show-toplevel')[:-2] .
        \ '/scripts/format-' . &filetype . '.sh'
  if v:shell_error != 0 || !filereadable(script_file)
    return
  endif
  let output = system(script_file . ' ' . file)
  if v:shell_error == 0
    let view = winsaveview()
    edit
    call winrestview(view)
  else
    echo output
  endif
endfunction
augroup format_code_on_save
  autocmd BufWriteCmd *.pp call FormatCode()
  autocmd BufWriteCmd *.yaml,*.eyaml,*.yml call FormatCode()
augroup end
