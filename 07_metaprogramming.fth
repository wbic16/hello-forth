\ Forth Lesson 07: Metaprogramming — the part that breaks your brain
\ Forth has two modes: INTERPRET and COMPILE.
\ The same word can behave differently depending on which mode you're in.
\ IMMEDIATE words execute during compilation instead of being compiled.
\ This is how IF, THEN, LOOP, etc. are implemented — in Forth itself.

\ ─── IMMEDIATE WORDS ────────────────────────────────────────────────────────
\ Mark a word as IMMEDIATE:

: NOW-OR-LATER  ." I run immediately!" CR ;
IMMEDIATE   \ this word runs AT COMPILE TIME, not at call time

: TEST-IMMEDIATE  NOW-OR-LATER ." After." CR ;
\ When the above line is compiled, NOW-OR-LATER fires during compilation.
\ The compiled word TEST-IMMEDIATE only has ." After." CR

TEST-IMMEDIATE   \ prints "After." — NOW-OR-LATER already ran at compile time

\ ─── POSTPONE ──────────────────────────────────────────────────────────────
\ If an immediate word is POSTPONED, it gets compiled instead of run:
: DEFERRED-EXEC  POSTPONE NOW-OR-LATER ;
IMMEDIATE

: TEST-POSTPONE  DEFERRED-EXEC ." After deferred." CR ;
\ NOW-OR-LATER is compiled INTO TEST-POSTPONE (via POSTPONE)
TEST-POSTPONE   \ prints: "I run immediately!" then "After deferred."

\ ─── THE COMPILE/INTERPRET BOUNDARY ─────────────────────────────────────────
\ [ switches to interpret mode INSIDE a definition
\ ] switches back to compile mode

: MIXED-MODE
   [ 3 4 + . CR ]   \ this runs at COMPILE TIME
   ." I run at call time." CR ;

MIXED-MODE   \ prints "After." from compile time, then the string at call time

\ ─── BUILDING A NEW CONTROL STRUCTURE ──────────────────────────────────────
\ Let's implement UNLESS (the opposite of IF):
\ Usage: condition UNLESS ... THEN

: UNLESS  ( flag -- )
   POSTPONE 0=       \ compile 0= into the calling word
   POSTPONE IF ;     \ compile IF into the calling word
IMMEDIATE

: TEST-UNLESS
   5 3 >             \ true
   UNLESS ." Shouldn't print." THEN
   5 10 >            \ false
   UNLESS ." Five is not greater than ten." THEN
   CR ;

TEST-UNLESS

\ ─── COMPILE-TIME CONSTANTS (like Rust const generics) ──────────────────────
\ CONSTANT creates a word that always pushes its value:
42 CONSTANT ANSWER
ANSWER . CR    \ 42

\ We can use constants at compile time:
: ADD-ANSWER  ( n -- n+42 )  ANSWER + ;
10 ADD-ANSWER . CR   \ 52

\ ─── A TINY DSL IN FORTH ──────────────────────────────────────────────────
\ This is Forth's killer feature: you can build a domain-specific language
\ that looks completely different from normal Forth.

\ A simple "assertion" DSL:
: ASSERT  ( flag -- )
   0= IF
      ." ASSERTION FAILED" CR
   THEN ;

: EXPECT=  ( a b -- )
   = ASSERT ;

5 DUP DOUBLE 10 EXPECT=     \ 5*2 = 10: passes silently
3 SQUARE 9 EXPECT=           \ 3^2 = 9: passes silently

\ ─── WHY THIS MATTERS ─────────────────────────────────────────────────────
\ In Rust, macros let you extend syntax at compile time.
\ In Forth, the boundary between compile and runtime is fluid and explicit.
\ You don't need a separate macro system — words ARE macros when IMMEDIATE.
\
\ Forth interpreters are typically 200-500 lines of assembly or C.
\ Everything else — IF, DO, LOOP, VARIABLE, CONSTANT — is built on top.
\ The system bootstraps itself. Chuck Moore wrote the first Forth in Forth.

." Lesson 07 complete." CR
BYE
