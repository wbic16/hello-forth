# Forth — Will's Crash Course

Forth for someone who knows Rust. Forget everything you know about how programs work.

## Why Forth

- **Voyager space probe** runs Forth. The interpreter fits in a few hundred bytes.
- **Stack-based**: no argument passing, no variables by default. Everything flows through the stack.
- **You are the compiler**: Forth's compiler is written in Forth. You can redefine anything, including the compiler itself.
- **Concatenative**: programs are just words composed together. A word is a named sequence of other words.
- **Metacircular**: Forth bootstraps itself. Chuck Moore wrote the first Forth *in Forth*.

## Mental Model (coming from Rust)

| Rust | Forth | Notes |
|------|-------|-------|
| `fn foo(a: i32) -> i32` | `: FOO ... ;` | No parameter names — args are on the stack |
| stack frame | data stack | Forth stack IS the calling convention |
| `return value` | leave result on stack | Caller finds it there |
| `let x = 5;` | `5 VARIABLE X` + `5 X !` | Variables are rare; stack is preferred |
| `println!("{}", x)` | `x . CR` | `.` pops and prints; `CR` = newline |
| `a + b` | `a b +` | RPN: operator comes AFTER operands |
| crate/module | `VOCABULARY` | Namespaced dictionary |
| `unsafe` | everything | Forth trusts you completely |

## Install

```bash
# Ubuntu/Debian
sudo apt install gforth

# macOS
brew install gforth

# Run interactively
gforth

# Run a file
gforth 01_basics.fth
```

## Lessons

| File | Concept |
|------|---------|
| `01_basics.fth` | Stack ops, arithmetic, `.` and `CR` |
| `02_words.fth` | Defining words, `:` and `;` |
| `03_control.fth` | IF/ELSE/THEN, loops, BEGIN/UNTIL |
| `04_memory.fth` | Variables, constants, arrays, `@` and `!` |
| `05_strings.fth` | String handling, type-ahead |
| `06_stack_kung_fu.fth` | DUP, DROP, SWAP, OVER, ROT, PICK, ROLL |
| `07_metaprogramming.fth` | Immediate words, `POSTPONE`, compile vs interpret |
| `08_phext_stack.fth` | Build a phext coordinate navigator in Forth |

## The Stack

```
Before: ( -- )   means empty stack
After:  ( n -- ) means one item on stack named n

: DOUBLE  ( n -- 2n )   2 * ;
: SQUARE  ( n -- n^2 )  DUP * ;
: CUBE    ( n -- n^3 )  DUP DUP * * ;
```

Read stack comments as: `( before -- after )`. They're documentation, not enforcement.
