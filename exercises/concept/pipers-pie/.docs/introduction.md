# Introduction

## Tail Recursion

A plain recursive function leaves work to be done after each call:

```ocaml
let rec sum numbers =
  match numbers with
  | [] -> 0
  | first :: rest -> first + sum rest
```

```text
sum [1; 2; 3]
= 1 + sum [2; 3]
= 1 + (2 + sum [3])
= 1 + (2 + (3 + sum []))
= 1 + (2 + (3 + 0))
= 6
```

OCaml has to remember every addition that is waiting, which takes memory.

### Tail calls

A call is a *tail call* if it is the last thing that the function does.
In `first + sum rest`, the call to `sum` is not a tail call, since the addition comes after it.

After a tail call there is nothing left to do, so there is nothing to remember.
A function whose calls to itself are all tail calls is *tail-recursive*.
It runs like a loop, and needs no more memory for a million steps than for ten.

### Accumulators

To make a function tail-recursive, carry the result so far as an extra argument, called an *accumulator*:

```ocaml
let sum numbers =
  let rec loop total remaining =
    match remaining with
    | [] -> total
    | first :: rest -> loop (total + first) rest
  in
  loop 0 numbers
```

```text
sum [1; 2; 3]
= loop 0 [1; 2; 3]
= loop 1 [2; 3]
= loop 3 [3]
= loop 6 []
= 6
```

Now the addition is done before the call.
The accumulator starts at 0, and the base case returns it.

`loop` is a helper function, defined inside `sum` with `let rec ... in`.
It can use the names of the function around it, such as `base` here:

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

### Building a list

When the accumulator is a [list][concept-lists], the result comes out backwards, since `::` adds at the front.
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

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
