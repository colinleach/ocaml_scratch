# Introduction

## Randomness

The module `Random` makes random values.
Every call can return something else, so the comments below show only what *might* come out.

### Numbers

```ocaml
let die () = Random.int 6 + 1
let year () = Random.int_incl 1900 1999
let temperature () = Random.float_range 36.0 42.0
```

```ocaml
die () (* => 4, for example *)
year () (* => 1962, for example *)
temperature () (* => 38.0177, for example *)
```

- `Random.int n` returns an integer from 0 to `n - 1`.
- `Random.int_incl low high` returns an integer from `low` to `high`, and both are included.
- `Random.float_range low high` returns a float from `low` to `high`, and `high` is not included.

### Functions that take `()`

There is a reason for the `()` in `die ()`.
Without it, `die` would be a value, which is calculated once, and stays the same for the rest of the program.
With it, `die` is a function, and every call makes a new number.

`()` is the only value of the type `unit`, so the type of `die` is `unit -> int`.
A function that needs no other argument takes this one, so that there is something to call it with.

### Lists

```ocaml
let colors = ["red"; "green"; "blue"]
let any_color () = List.random_element_exn colors
let mixed () = List.permute colors
```

```ocaml
any_color () (* => "green", for example *)
mixed () (* => ["blue"; "red"; "green"], for example *)
```

- `List.random_element_exn` returns one of the elements.
  Two calls can return the same one.
  The ending `_exn` means that the function can raise an exception: here, if the [list][concept-lists] is empty.
- `List.permute` returns a list with the same elements in a random order.

`List.take` returns the first few elements of a list:

```ocaml
List.take colors 2 (* => ["red"; "green"] *)
```

### Random, but the same

The numbers come from a calculation, which starts with a number called the *seed*.
The same seed gives the same numbers.

`Base` chooses another seed in every run, so a program gets other numbers each time.
If you want the same ones again, for example to find a mistake, call `Random.init` with a seed of your own, as in `Random.init 42`.
You do not need this in the exercise.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
