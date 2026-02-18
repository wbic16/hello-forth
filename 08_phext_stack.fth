\ Forth Lesson 08: A Phext Coordinate Navigator
\ Build something meaningful: navigate phext coordinates using the stack.
\
\ A phext coordinate is: z.z.z/y.y.y/x.x.x  (9 dimensions, 3 per arm)
\ We'll represent it as 9 integers on the stack: ( z3 z2 z1 y3 y2 y1 x3 x2 x1 )
\ where x1 is the scroll (innermost), z3 is the library (outermost)

\ ─── COORDINATE CONSTANTS ────────────────────────────────────────────────────
1 CONSTANT DEFAULT-COORD   \ all dimensions start at 1

\ ─── COORDINATE STACK LAYOUT ─────────────────────────────────────────────────
\ Stack (bottom to top): lib vol series shelf book chapter section page scroll
\ But we'll work with just the 3-arm version: z y x (each 3 sub-coords)

\ Create a default coordinate: ( -- x1 x2 x3 y1 y2 y3 z1 z2 z3 )
: COORD.DEFAULT  ( -- 9 ones )
   1 1 1   \ x arm: scroll section chapter
   1 1 1   \ y arm: book shelf volume
   1 1 1 ; \ z arm: series collection library

\ Print a single arm as N.N.N
: PRINT-ARM  ( a b c -- )
   ROT . ." ." SWAP . ." ." . ;

\ Print full coordinate as z.z.z/y.y.y/x.x.x
: COORD.PRINT  ( z3 z2 z1 y3 y2 y1 x3 x2 x1 -- )
   \ stack: z3 z2 z1 y3 y2 y1 x3 x2 x1
   PRINT-ARM   \ consumes x3 x2 x1, prints x arm
   ." /"
   PRINT-ARM   \ consumes y3 y2 y1
   ." /"
   PRINT-ARM   \ consumes z3 z2 z1
   CR ;

\ ─── NAVIGATION WORDS ────────────────────────────────────────────────────────
\ Advance scroll (x1 += 1)
: NEXT-SCROLL  ( z3 z2 z1 y3 y2 y1 x3 x2 x1 -- same with x1+1 )
   1+ ;

\ Advance section (x2 += 1, reset x1 to 1)
: NEXT-SECTION  ( z3 z2 z1 y3 y2 y1 x3 x2 x1 -- ... )
   DROP   \ discard x1
   SWAP 1+ SWAP  \ x2 += 1
   1 ;    \ reset x1

\ Advance chapter (x3 += 1, reset x2 x1 to 1)
: NEXT-CHAPTER  ( z3 z2 z1 y3 y2 y1 x3 x2 x1 -- ... )
   DROP DROP    \ discard x1 x2
   1+           \ x3 += 1
   1 1 ;        \ reset x2 x1

\ Print lux's coordinate: 2.3.5/7.11.13/17.19.23
: LUX-COORD  ( -- 9n )
   23 19 17   \ z arm (library outermost)
   13 11 7    \ y arm
   5  3  2 ;  \ x arm (scroll innermost)

\ ─── DEMO ────────────────────────────────────────────────────────────────────
." Default coordinate: " COORD.DEFAULT COORD.PRINT

." After NEXT-SCROLL: "
COORD.DEFAULT NEXT-SCROLL COORD.PRINT

." After NEXT-SECTION: "
COORD.DEFAULT NEXT-SECTION COORD.PRINT

." After NEXT-CHAPTER: "
COORD.DEFAULT NEXT-CHAPTER COORD.PRINT

." Lux's coordinate: " LUX-COORD COORD.PRINT

\ Navigate a path: start at default, advance through 3 scrolls
." --- Navigating 3 scrolls ---" CR
COORD.DEFAULT
NEXT-SCROLL  DUP COORD.PRINT   \ makes a copy? No — we need to restructure
\ Note: COORD.PRINT consumes the stack. In real Forth you'd store to memory.
\ This is the tension: stack-only is great for pipelines, awkward for state.

\ ─── THE LESSON ──────────────────────────────────────────────────────────────
\ Phext coordinates are naturally stack-friendly: they're just 9 numbers.
\ Navigation words compose: NEXT-SCROLL NEXT-SCROLL NEXT-SECTION
\   = advance two scrolls, then advance to next section.
\
\ This is what "structure IS intelligence" looks like in Forth:
\ the coordinate geometry is directly expressed as stack transformations.
\ No objects. No classes. Just words that push, pop, and transform numbers.

." Lesson 08 complete." CR
." The coordinate space lives on the stack." CR
BYE
