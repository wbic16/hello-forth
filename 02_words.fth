\ Forth Lesson 02: Defining Words
\ A "word" is Forth's only abstraction. Functions, operators, types — all words.
\ The dictionary is just a linked list of words.

\ DEFINING A WORD ────────────────────────────────────────────────────────────
\ : NAME   body ;
\ Colon begins definition. Semicolon ends it.

: DOUBLE  ( n -- 2n )   2 * ;
: SQUARE  ( n -- n^2 )  DUP * ;
: CUBE    ( n -- n^3 )  DUP DUP * * ;

5 DOUBLE .  CR    \ 10
4 SQUARE .  CR    \ 16
3 CUBE   .  CR    \ 27

\ Words compose naturally — just put them in sequence:
: DOUBLE-SQUARE  ( n -- 2n-squared )  DOUBLE SQUARE ;
3 DOUBLE-SQUARE .  CR    \ (3*2)^2 = 36

\ Stack comment convention:
\ ( before -- after )  is documentation only — Forth doesn't check it.
\ Be honest with your stack comments. Future you will thank you.

\ FIBONACCI (recursive via helper) ──────────────────────────────────────────
: FIB  ( n -- fib(n) )
   DUP 1 <=              \ n <= 1?
   IF                    \ yes: base case
      DROP 1             \ discard n, return 1
   ELSE
      DUP  1 - RECURSE   \ fib(n-1)
      SWAP 2 - RECURSE   \ fib(n-2)  [note: n still on return stack side]
      +                  \ fib(n-1) + fib(n-2)
   THEN ;

\ ( iterative fib left as exercise — DO loops and ROT interact subtly )
\ 10 FIB-ITER .  CR

\ PRINTING HELPERS ───────────────────────────────────────────────────────────
: SAY-HI    ( -- )  ." Hello from Forth!" CR ;
: PRINT-N   ( n -- ) . CR ;
: PRINT-2   ( a b -- ) . ." and " . CR ;

SAY-HI
42 PRINT-N
3 7 PRINT-2

\ FACTORIAL ──────────────────────────────────────────────────────────────────
: FACTORIAL  ( n -- n! )
   DUP 0= IF DROP 1 EXIT THEN   \ 0! = 1
   DUP 1 - RECURSE * ;

5 FACTORIAL PRINT-N    \ 120
10 FACTORIAL PRINT-N   \ 3628800

\ STACK JUGGLING WORD ────────────────────────────────────────────────────────
\ Calculate (a^2 + b^2) using only stack ops — no variables
: SUM-OF-SQUARES  ( a b -- a^2+b^2 )
   DUP *        \ a b^2
   SWAP DUP *   \ b^2 a^2
   + ;

3 4 SUM-OF-SQUARES PRINT-N   \ 25 (3^2 + 4^2 = 9+16)

." Lesson 02 complete." CR
BYE
