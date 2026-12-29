" Rockstar 2, d'après la grammaire officielle (rockstar.peg, github.com/RockstarLang/rockstar)
if exists("b:current_syntax")
  finish
endif

syn case ignore

syn keyword rockstarFunction say shout scream whisper print write listen debug
syn keyword rockstarConditional if when then else otherwise
syn keyword rockstarRepeat while until for every break continue take
syn keyword rockstarKeyword let be put into in to now says said holds hold like so
syn keyword rockstarKeyword takes wants taking call give giving return send back exit
syn keyword rockstarKeyword build increment raise grow up knock decrement lower tear down turn around round
syn keyword rockstarKeyword rock push roll pop at using cut split shatter join unite gather cast burn
syn keyword rockstarKeyword delete remove forget destroy end yeah baby oh
syn keyword rockstarOperator is was are were am isnt aint wasnt arent werent not non and or nor
syn keyword rockstarOperator exactly totally really than above over under below
syn keyword rockstarOperator greater higher bigger stronger more less smaller weaker
syn keyword rockstarOperator plus with minus without times of divided by between
syn keyword rockstarBoolean true yes ok right false lies no wrong
syn keyword rockstarConstant null nothing nowhere nobody gone mysterious empty silent silence

syn match rockstarKeyword "\<ooh\+\>"
syn match rockstarKeyword "@dump\>"
syn match rockstarOperator "\v<%(is|ai|was|are|were)n't>"
syn match rockstarOperator "\v'%(s|re|n')\ze%(\s|$)"
syn match rockstarOperator "\<as\>"
syn match rockstarOperator "\v<as\s+%(great|high|big|strong|low|small|weak|less)\s+as>"
syn match rockstarOperator "[-+*/=<>&]\|!="

syn match rockstarPronoun "\v<%(they|them|she|him|her|hir|zie|zir|xem|ver|ze|ve|xe|it|he|you|me|i)>"

" Variables communes (my heart), propres (Doctor Feelgood), puis noms de fonctions
syn match rockstarVariable "\v<%(an?|the|my|your|our|their|his|her)\s+%(%(back|up|down|around|into|is|was|with|and|at)>)@!\k+"
syn match rockstarVariable "\v\C<\u\k*%(\s+\u\k*)+>"
syn match rockstarFunctionName "\v<%(%(an?|the|my|your|our|their|his|her)\s+)?\k+\ze\s+%(takes|wants|taking)>"
syn match rockstarFunctionName "\v\C<\u\k*%(\s+\u\k*)+\ze\s+%(takes|wants|taking)>"

syn match rockstarNumber "\v<\d+%(\.\d+)?>"
syn region rockstarString start=+"+ end=+"+

" Littéraux poétiques : la longueur des mots donne les chiffres (`like a rolling stone`)
syn match rockstarPoetic "\v%(<%(like|so|holds?)\s+)@<=[^0-9" \t]%([^.]|\.\.\.)*" contains=rockstarComment
" Forme v1 `X is mots…`, seulement en début de ligne : dans `If X is Y`, c'est une comparaison
syn match rockstarPoetic "\v%(^\s*%(%(if|when|while|until|for|else|otherwise|put|let|say|shout|scream|whisper|print|write|give|giving|return|send|rock|push|call|build|knock|turn|cut|split|shatter|join|unite|gather|cast|burn|debug)>)@!\k+%(\s+\k+){0,4}%(\s+%(is|was|are|were|am)|'s|'re)\s+)@<=%(%(plus|with|minus|without|times|of|divided|between|over|like|so|and|or|nor|not|non|now|as|exactly|totally|really|above|under|below|null|nothing|nowhere|nobody|gone|true|yes|ok|right|false|lies|no|wrong|empty|silent|silence|mysterious|greater|higher|bigger|stronger|more|less|lower|smaller|weaker)>)@!\a%([^.]|\.\.\.)*" contains=rockstarComment
syn match rockstarPoeticString "\v%(^\s*%(%(say|shout|scream|whisper|print|write)>)@!\k+%(\s+\k+){0,4}\s+%(says?|said)\s)@<=.+$"

syn region rockstarComment start="(" end=")" contains=rockstarComment,@Spell extend
syn region rockstarComment start="{" end="}" contains=@Spell
syn region rockstarComment start="\[" end="\]" contains=@Spell
syn match rockstarComment "#.*$" contains=@Spell

hi def link rockstarFunction Function
hi def link rockstarFunctionName Function
hi def link rockstarConditional Conditional
hi def link rockstarRepeat Repeat
hi def link rockstarKeyword Keyword
hi def link rockstarOperator Operator
hi def link rockstarBoolean Boolean
hi def link rockstarConstant Constant
hi def link rockstarPronoun Special
hi def link rockstarVariable Identifier
hi def link rockstarNumber Number
hi def link rockstarPoetic Number
hi def link rockstarString String
hi def link rockstarPoeticString String
hi def link rockstarComment Comment

let b:current_syntax = "rockstar"
