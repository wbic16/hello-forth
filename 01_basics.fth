\ Forth Lesson 01: The Stack, Arithmetic, Output
\ Run: gforth 01_basics.fth
\ Lines starting with \ are comments. ( inline ) is also a comment word.

\ THE STACK ─────────────────────────────────────────────────────────────────
\ Forth has no variables by default. Numbers go on the stack.
\ The stack is last-in, first-out (like a physical stack of plates).

\ Push numbers by typing them:
5       \ stack: 5
3       \ stack: 5 3   (3 is on top)

\ Arithmetic operators consume their operands and push the result:
+       \ stack: 8     ( 5 3 + = 8 )

\ Print with . (dot) — pops and prints the top of stack
.       \ prints: 8    stack is now empty

CR      \ newline

\ More arithmetic
10 4 -  .  CR    \ 10 - 4 = 6
10 4 *  .  CR    \ 10 * 4 = 40
10 4 /  .  CR    \ 10 / 4 = 2  (integer division)
10 4 MOD .  CR   \ 10 mod 4 = 2

\ STACK INSPECTION ──────────────────────────────────────────────────────────
\ .S shows the stack without consuming it (debug tool)
1 2 3
.S      \ prints: 1 2 3 <3>   (bottom to top, count at end)
CR

\ Clear the stack
DROP DROP DROP

\ BASIC STACK WORDS ─────────────────────────────────────────────────────────
\ DUP  ( n -- n n )     duplicate top
\ DROP ( n -- )         discard top
\ SWAP ( a b -- b a )   swap top two
\ OVER ( a b -- a b a ) copy second item to top

5 DUP   .S CR    \ 5 5
DROP DROP

3 7 SWAP .S CR   \ 7 3
DROP DROP

1 2 OVER .S CR   \ 1 2 1
DROP DROP DROP

\ COMPARISON AND BOOLEANS ────────────────────────────────────────────────────
\ In Forth: TRUE = -1 (all bits set), FALSE = 0
\ This is important — not 1, but -1

5 5 =  .  CR    \ -1 (true)
5 3 =  .  CR    \ 0  (false)
5 3 >  .  CR    \ -1 (true)
5 3 <  .  CR    \ 0  (false)

\ AND OR NOT work as bitwise AND on -1/0 (which happens to be logical)
-1 -1 AND .  CR  \ -1 (true AND true)
-1  0 AND .  CR  \ 0  (true AND false)
-1 0= .  CR      \ 0  (NOT true: 0= means "is zero?")

\ OUTPUT ────────────────────────────────────────────────────────────────────
\ .  = print integer (decimal)
\ CR = carriage return (newline)
\ EMIT = print a character by ASCII code
72 EMIT  101 EMIT  108 EMIT  108 EMIT  111 EMIT  CR  \ Hello

\ ." prints a string literal (note the space after .")
." Welcome to Forth!" CR

\ . for hex output:
HEX
255 . CR   \ FF
DECIMAL    \ back to decimal

." Lesson 01 complete." CR

BYE
