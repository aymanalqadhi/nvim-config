syntax clear

" Keywords and types
syntax keyword fgaKeyword type relations define module model schema from
syntax keyword fgaType and or
syntax match fgaType 'but not'

" Define statements (word being defined as function)
syntax match fgaDefineWord '\\vdefine \\zs\\w+\\ze:'

" Operators and delimiters
syntax match fgaOperator ':'
syntax match fgaDelimiter '[\\[\\](),]'

" Comments
syntax match fgaComment ' #.*$'
syntax match fgaComment '^#.*$'

hi def link fgaKeyword    Keyword
hi def link fgaType       Type
hi def link fgaOperator   Operator
hi def link fgaDefineWord Function
hi def link fgaDelimiter  Delimiter
hi def link fgaComment    Comment
