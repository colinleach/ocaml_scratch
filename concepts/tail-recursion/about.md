# About

A plain recursive function leaves work to be done after each call:

```ocaml
let rec sum numbers =
  match numbers with
  | [] -> 0
  | first :: rest -> first + sum rest
```

OCaml cannot add `first` until `sum rest` has given its result.
Meanwhile, it has to remember `first`, and where to continue, on the [*stack*][wiki-call-stack].
For a [list][concept-lists] of 1000 numbers, 1000 additions are waiting at the deepest point:

```text
sum [1; 2; 3]
= 1 + sum [2; 3]
= 1 + (2 + sum [3])
= 1 + (2 + (3 + sum []))
= 1 + (2 + (3 + 0))
= 6
```

## Tail calls

A call is a *tail call* if it is the last thing that the function does, so that its result is the function's result.

| Expression                              | Is `f x` a tail call?                  |
| --------------------------------------- | -------------------------------------- |
| `f x`                                   | yes                                    |
| `if a then f x else 0`                  | yes                                    |
| `let y = 2 in f x`                      | yes                                    |
| `1 + f x`                               | no, the addition comes after it        |
| `y :: f x`                              | no, the `::` comes after it            |
| `if f x then 1 else 2`                  | no, the choice comes after it          |

For a tail call, there is nothing left to remember.
OCaml reuses the space of the current call for the next one, so the stack does not grow.

A function is *tail-recursive* if all its calls to itself are tail calls.
It runs like a loop, in the same amount of memory for a hundred steps or a hundred million.

## Accumulators

The usual way to make a function tail-recursive is to carry the result so far as an extra argument, called an *accumulator*:

```ocaml
let sum numbers =
  let rec loop total remaining =
    match remaining with
    | [] -> total
    | first :: rest -> loop (total + first) rest
  in
  loop 0 numbers
```

```ocaml
sum [1; 2; 3] (* => 6 *)
```

The addition is now done *before* the call:

```text
loop 0 [1; 2; 3]
= loop 1 [2; 3]
= loop 3 [3]
= loop 6 []
= 6
```

Compare this with the plain version:

- The start value, 0, was the result of the base case, and is now the first value of the accumulator.
- The base case returns the accumulator.

### The local helper function

`loop` is defined inside `sum`, with `let rec ... in`.
The rest of the program does not see it, and nobody can call it with a wrong start value.
The names `loop`, `go` and `aux` are common for such helpers.

A helper can use the names of the function around it, so a value that does not change need not be an argument:

```ocaml
let power base exponent =
  let rec loop result count =
    if count = 0 then result else loop (result * base) (count - 1)
  in
  loop 1 exponent
```

```ocaml
power 2 10 (* => 1024 *)
```

There can be more than one accumulator.
This function keeps the last two numbers of the [Fibonacci sequence][wiki-fibonacci]:

```ocaml
let fibonacci n =
  let rec loop current next count =
    if count = 0 then current else loop next (current + next) (count - 1)
  in
  loop 0 1 n
```

```ocaml
fibonacci 50 (* => 12586269025 *)
```

## Building a list

An accumulator can be a list, but `::` adds at the front, so the result comes out backwards.
`List.rev` puts it right at the end:

```ocaml
let double_all numbers =
  let rec loop doubled remaining =
    match remaining with
    | [] -> List.rev doubled
    | first :: rest -> loop ((2 * first) :: doubled) rest
  in
  loop [] numbers
```

```ocaml
double_all [1; 2; 3] (* => [2; 4; 6] *)
```

Reversing once at the end is cheap.
Adding each element at the end of the list, with `@`, would copy the whole list every time.

## When does it matter?

Tail recursion is not a rule for all functions.
The plain version is often easier to read, and just as fast.

The stack is large, too.
OCaml 5 allows it to grow to about a gigabyte, enough for millions of plain recursive calls.
Only beyond that does a program stop with the [exception][concept-exceptions] `Stack_overflow`.
Older books and articles warn of much smaller limits, which came from the operating system.

Tail recursion is a good choice when:

- the number of steps can be very large, or has no limit, as in a program that waits for requests forever;
- an accumulator is the natural way to think about the problem, as with `fibonacci`, where the plain version would do the same work over and over.

For a tree, from the [Recursive Variants concept][concept-recursive-variants], where a function calls itself for each branch, plain recursion is almost always the best choice.

The functions in `List` take care of long lists themselves, so you do not have to think about this when you use them.

## Asking the compiler

It is easy to think that a call is a tail call when it is not.
The attribute `[@tailcall]` asks the compiler to check:

```ocaml
let rec sum_wrong numbers =
  match numbers with
  | [] -> 0
  | first :: rest -> first + (sum_wrong [@tailcall]) rest
```

```text
Warning 51 [wrong-tailcall-expectation]: expected tailcall
```

There is also `[@tail_mod_cons]`, for functions that build a list:

```ocaml
let[@tail_mod_cons] rec increment_all numbers =
  match numbers with
  | [] -> []
  | first :: rest -> (first + 1) :: increment_all rest
```

```ocaml
increment_all [1; 2; 3] (* => [2; 3; 4] *)
```

The compiler then handles the last `::` in a special way, so that the plain version does not use the stack.
See [the manual][ref-manual-tail-mod-cons] for the details.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-recursive-variants]: https://exercism.org/tracks/ocaml/concepts/recursive-variants
[ref-manual-tail-mod-cons]: https://ocaml.org/manual/5.5/tail_mod_cons.html
[wiki-call-stack]: https://en.wikipedia.org/wiki/Call_stack
[wiki-fibonacci]: https://en.wikipedia.org/wiki/Fibonacci_sequence
