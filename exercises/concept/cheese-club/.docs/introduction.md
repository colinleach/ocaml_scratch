# Introduction

## Higher-Order Functions

In OCaml, a function is a value, like a number or a string.
A *higher-order function* is one that takes a function as an argument:

```ocaml
let twice f x = f (f x)

let triple n = 3 * n
```

```ocaml
twice triple 2 (* => 18 *)
```

`f` is a parameter like any other, and `f x` calls whatever function it holds.

### Anonymous functions

A small function that is needed only once does not need a name.
`fun` makes one on the spot:

```ocaml
twice (fun n -> 3 * n) 2 (* => 18 *)
```

`fun n -> 3 * n` is a function with the parameter `n`.
It needs parentheses around it when it is an argument.

### Functions for lists

The module `List` has functions that go through a [list][concept-lists] for you.
They take a function as the labelled argument `~f`, and call it for the elements:

```ocaml
let numbers = [1; 2; 3; 4; 5; 6]
let is_even n = n % 2 = 0
```

`List.map` returns the results for all the elements:

```ocaml
List.map numbers ~f:triple (* => [3; 6; 9; 12; 15; 18] *)
List.map numbers ~f:(fun n -> n * n) (* => [1; 4; 9; 16; 25; 36] *)
```

`List.filter` returns the elements for which the function returns `true`:

```ocaml
List.filter numbers ~f:is_even (* => [2; 4; 6] *)
```

`List.for_all` tells whether the function returns `true` for every element, and `List.exists` whether it does for at least one.
`List.count` returns for how many elements it does, and `List.find` returns the first of them, as an [option][concept-options]:

```ocaml
List.for_all numbers ~f:is_even (* => false *)
List.exists numbers ~f:is_even (* => true *)
List.count numbers ~f:is_even (* => 3 *)
List.find numbers ~f:is_even (* => Some 2 *)
```

`List.filter_map` is for a function that returns an option.
It keeps the contents of each `Some`, and leaves out each `None`:

```ocaml
let half n = if is_even n then Some (n / 2) else None
```

```ocaml
List.filter_map numbers ~f:half (* => [1; 2; 3] *)
```

### Closures

A function can use the names that are visible where it is written:

```ocaml
let longer_than limit words =
  List.filter words ~f:(fun word -> String.length word > limit)
```

```ocaml
longer_than 3 ["a"; "list"; "of"; "words"] (* => ["list"; "words"] *)
```

`List.filter` gives the function only the word, and the function remembers `limit` by itself.
Such a function is called a *closure*.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
