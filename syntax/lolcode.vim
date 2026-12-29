" LOLCODE 1.2 à 1.4, d'après les mots-clés de lci (github.com/justinmeza/lci)
if exists("b:current_syntax")
  finish
endif

syn case match

syn keyword lolcodeKeyword HAI KTHXBYE KTHX ITZ LIEK R AN YR A MKAY SRS IZ
syn keyword lolcodeConditional MEBBE OIC OMG OMGWTF GTFO
syn keyword lolcodeRepeat UPPIN NERFIN TIL WILE
syn keyword lolcodeOperator NOT DIFFRINT SMOOSH MAEK
syn keyword lolcodeFunction VISIBLE INVISIBLE GIMMEH
syn keyword lolcodeType NOOB NUMBR NUMBAR TROOF YARN BUKKIT
syn keyword lolcodeBoolean WIN FAIL
syn keyword lolcodeIt IT

syn match lolcodeKeyword "\v<%(HAS\s+AN?|IS\s+NOW\s+A|O\s+HAI\s+IM|IM\s+LIEK|I\s+DUZ)>"
syn match lolcodeKeyword "\v<I\ze\s+%(HAS|IZ)>"
syn match lolcodeKeyword "\v<%(HOW\s+IZ%(\s+I)?|IF\s+U\s+SAY\s+SO|FOUND\s+YR)>"
syn match lolcodeInclude "\v<CAN\s+HAS>"
syn match lolcodeConditional "\v<%(O\s+RLY|WTF)>\??"
syn match lolcodeConditional "\v<%(YA\s+RLY|NO\s+WAI)>"
syn match lolcodeRepeat "\v<IM\s+%(IN|OUTTA)\s+YR>"
syn match lolcodeOperator "\v<%(SUM|DIFF|PRODUKT|QUOSHUNT|MOD|BIGGR|SMALLR|BOTH|EITHER|WON|ALL|ANY)\s+OF>"
syn match lolcodeOperator "\v<BOTH\s+SAEM>"
syn match lolcodeOperator "'Z\>"

" Nom de fonction : `HOW IZ I nom` (déclaration) et `I IZ nom` (appel)
syn match lolcodeFunctionName "\v%(<HOW\s+IZ\s+\k+\s+)@<=\k+"
syn match lolcodeFunctionName "\v%(<I\s+IZ\s+)@<=\k+"

syn match lolcodeNumber "\v<\d+%(\.\d+)?>"
syn match lolcodeNumber "\v-\d+%(\.\d+)?>"
syn match lolcodeContinuation "\v%(\.\.\.|…)\s*$"

syn match lolcodeEscape contained "\v:%([)>o":]|\(\x+\)|\[[^\]]*\]|\{[^}]*\})"
syn region lolcodeString start=+"+ skip=+:[:"]+ end=+"+ oneline contains=lolcodeEscape

syn match lolcodeComment "\<BTW\>.*$" contains=@Spell
syn region lolcodeComment start="\<OBTW\>" end="\<TLDR\>" contains=@Spell

hi def link lolcodeKeyword Keyword
hi def link lolcodeConditional Conditional
hi def link lolcodeRepeat Repeat
hi def link lolcodeOperator Operator
hi def link lolcodeFunction Function
hi def link lolcodeFunctionName Function
hi def link lolcodeInclude Include
hi def link lolcodeType Type
hi def link lolcodeBoolean Boolean
hi def link lolcodeIt Special
hi def link lolcodeNumber Number
hi def link lolcodeContinuation Special
hi def link lolcodeEscape SpecialChar
hi def link lolcodeString String
hi def link lolcodeComment Comment

let b:current_syntax = "lolcode"
