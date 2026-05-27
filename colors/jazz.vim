set background=light
highlight clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "jazz"

" Terminal colors
let g:terminal_color_0  = '#fff176'
let g:terminal_color_1  = '#e06c75'
let g:terminal_color_2  = '#668e3d'
let g:terminal_color_3  = '#c49041'
let g:terminal_color_4  = '#8c71bf'
let g:terminal_color_5  = '#c678dd'
let g:terminal_color_6  = '#878b91'
let g:terminal_color_7  = '#abb2bf'
let g:terminal_color_8  = '#548962'
let g:terminal_color_9  = '#d19a66'
let g:terminal_color_10 = '#668e3d'
let g:terminal_color_11 = '#c49041'
let g:terminal_color_12 = '#8c71bf'
let g:terminal_color_13 = '#c678dd'
let g:terminal_color_14 = '#5e6091'
let g:terminal_color_15 = '#f2f7ff'

" Editor colors
hi Normal          guifg=#3f3f3f guibg=#f3f2f1 ctermfg=237 ctermbg=255
hi Cursor          guifg=#f3f2f1 guibg=#9acf9f ctermfg=255 ctermbg=151
hi CursorLine      guibg=#e8e7e6 ctermbg=254
hi CursorLineNr    guifg=#548962 guibg=#e8e7e6 ctermfg=65 ctermbg=254
hi LineNr          guifg=#878b91 guibg=#f3f2f1 ctermfg=102 ctermbg=255
hi Visual          guifg=#000000 guibg=#a5d6a7 ctermfg=0 ctermbg=151
hi VisualNOS       guifg=#000000 guibg=#a5d6a7 ctermfg=0 ctermbg=151

" Syntax highlighting
hi Comment         guifg=#878b91 gui=italic ctermfg=102
hi Constant        guifg=#c49041 ctermfg=173
hi String          guifg=#668e3d ctermfg=65
hi Character       guifg=#668e3d ctermfg=65
hi Number          guifg=#d19a66 ctermfg=173
hi Boolean         guifg=#d19a66 ctermfg=173
hi Float           guifg=#d19a66 ctermfg=173

hi Identifier      guifg=#e06c75 ctermfg=167
hi Function        guifg=#8c71bf ctermfg=103

hi Statement       guifg=#c678dd gui=bold ctermfg=176
hi Conditional     guifg=#c678dd ctermfg=176
hi Repeat          guifg=#c678dd ctermfg=176
hi Label           guifg=#c678dd ctermfg=176
hi Operator        guifg=#5e6091 ctermfg=60
hi Keyword         guifg=#c678dd ctermfg=176
hi Exception       guifg=#e06c75 ctermfg=167

hi PreProc         guifg=#c49041 ctermfg=173
hi Include         guifg=#8c71bf ctermfg=103
hi Define          guifg=#c678dd ctermfg=176
hi Macro           guifg=#e06c75 ctermfg=167
hi PreCondit       guifg=#c49041 ctermfg=173

hi Type            guifg=#c49041 ctermfg=173
hi StorageClass    guifg=#c49041 ctermfg=173
hi Structure       guifg=#c49041 ctermfg=173
hi Typedef         guifg=#c49041 ctermfg=173

hi Special         guifg=#5e6091 ctermfg=60
hi SpecialChar     guifg=#d19a66 ctermfg=173
hi Tag             guifg=#e06c75 ctermfg=167
hi Delimiter       guifg=#3f3f3f ctermfg=237
hi SpecialComment  guifg=#548962 ctermfg=65
hi Debug           guifg=#e06c75 ctermfg=167

hi Underlined      guifg=#8c71bf gui=underline ctermfg=103 cterm=underline
hi Ignore          guifg=#878b91 ctermfg=102
hi Error           guifg=#e06c75 guibg=#fff176 ctermfg=167 ctermbg=228
hi Todo            guifg=#c678dd guibg=#fff176 gui=bold ctermfg=176 ctermbg=228

" UI elements
hi StatusLine      guifg=#3f3f3f guibg=#abb2bf gui=bold ctermfg=237 ctermbg=249
hi StatusLineNC    guifg=#878b91 guibg=#e8e7e6 ctermfg=102 ctermbg=254
hi VertSplit       guifg=#abb2bf guibg=#abb2bf ctermfg=249 ctermbg=249
hi TabLine         guifg=#878b91 guibg=#e8e7e6 ctermfg=102 ctermbg=254
hi TabLineFill     guifg=#878b91 guibg=#e8e7e6 ctermfg=102 ctermbg=254
hi TabLineSel      guifg=#3f3f3f guibg=#a5d6a7 gui=bold ctermfg=237 ctermbg=151
hi Title           guifg=#8c71bf gui=bold ctermfg=103

hi Pmenu           guifg=#3f3f3f guibg=#e8e7e6 ctermfg=237 ctermbg=254
hi PmenuSel        guifg=#000000 guibg=#a5d6a7 ctermfg=0 ctermbg=151
hi PmenuSbar       guibg=#abb2bf ctermbg=249
hi PmenuThumb      guibg=#878b91 ctermbg=102

hi Search          guifg=#3f3f3f guibg=#fff176 ctermfg=237 ctermbg=228
hi IncSearch       guifg=#3f3f3f guibg=#9acf9f ctermfg=237 ctermbg=151

hi MatchParen      guifg=#000000 guibg=#9acf9f gui=bold ctermfg=0 ctermbg=151

hi Folded          guifg=#548962 guibg=#e8e7e6 ctermfg=65 ctermbg=254
hi FoldColumn      guifg=#878b91 guibg=#e8e7e6 ctermfg=102 ctermbg=254

hi DiffAdd         guifg=#668e3d guibg=#e8f5e9 ctermfg=65 ctermbg=194
hi DiffChange      guifg=#c49041 guibg=#fff9c4 ctermfg=173 ctermbg=230
hi DiffDelete      guifg=#e06c75 guibg=#ffebee ctermfg=167 ctermbg=224
hi DiffText        guifg=#8c71bf guibg=#e1bee7 gui=bold ctermfg=103 ctermbg=182

hi SignColumn      guibg=#f3f2f1 ctermbg=255
hi ColorColumn     guibg=#e8e7e6 ctermbg=254

hi SpellBad        guisp=#e06c75 gui=undercurl ctermfg=167 cterm=underline
hi SpellCap        guisp=#8c71bf gui=undercurl ctermfg=103 cterm=underline
hi SpellLocal      guisp=#c49041 gui=undercurl ctermfg=173 cterm=underline
hi SpellRare       guisp=#c678dd gui=undercurl ctermfg=176 cterm=underline

" Misc
hi Directory       guifg=#8c71bf ctermfg=103
hi ErrorMsg        guifg=#e06c75 guibg=#f3f2f1 ctermfg=167 ctermbg=255
hi WarningMsg      guifg=#c49041 ctermfg=173
hi ModeMsg         guifg=#668e3d gui=bold ctermfg=65
hi MoreMsg         guifg=#668e3d ctermfg=65
hi Question        guifg=#8c71bf ctermfg=103
hi WildMenu        guifg=#000000 guibg=#9acf9f ctermfg=0 ctermbg=151
hi NonText         guifg=#abb2bf ctermfg=249
hi SpecialKey      guifg=#abb2bf ctermfg=249
