# About

The module [`Random`][ref-base-random] makes random values, for games, simulations and tests.

Every call can return something else, so the comments in the examples below show only what *might* come out.

## Numbers

```ocaml
let die () = Random.int 6 + 1
let year () = Random.int_incl 1900 1999
let probability () = Random.float 1.0
let temperature () = Random.float_range 36.0 42.0
let coin () = Random.bool ()
```

```ocaml
die () (* => 4, for example *)
year () (* => 1962, for example *)
probability () (* => 0.334, for example *)
```

| Call                          | Result                                              |
| ----------------------------- | --------------------------------------------------- |
| `Random.int n`                | an integer from 0 to `n - 1`                        |
| `Random.int_incl low high`    | an integer from `low` to `high`, both *included*    |
| `Random.float x`              | a float from 0.0 to `x`                             |
| `Random.float_range low high` | a float from `low` to `high`, which is not included |
| `Random.bool ()`              | `true` or `false`                                   |

- `Random.int n` never returns `n` itself, and `n` must be at least 1.
- `Random.int_incl` raises an [exception][concept-exceptions] if `low` is larger than `high`.

All the values are equally likely.
But the sum of two dice is not the same as `Random.int_incl 2 12`, since there are more ways to make 7 than to make 12.

## Functions that take `()`

There is a reason for the `()` in `die ()`.
Without it, `die` would be a value, which is calculated once:

```ocaml
let always_the_same = Random.int 6 + 1
let new_each_time () = Random.int 6 + 1
```

`always_the_same` is a random number, but it is the same number for the rest of the program.
`new_each_time ()` calculates a new one with each call.

`()` is the only value of the type `unit`.
A function that needs no other argument takes this one, so that there is something to call it with.

## Lists

```ocaml
let colors = ["red"; "green"; "blue"]
let any_color () = List.random_element_exn colors
let mixed () = List.permute colors
```

```ocaml
any_color () (* => "green", for example *)
mixed () (* => ["blue"; "red"; "green"], for example *)
```

- `List.random_element_exn` returns one of the elements, and raises an exception if the [list][concept-lists] is empty.
- `List.random_element` returns an [option][concept-options], which is `None` for an empty list.
- `List.permute` returns a list with the same elements in a random order.

Calling `List.random_element_exn` twice can return the same element twice.
To draw several *different* elements, as with cards, shuffle the list, and take the first few:

```ocaml
let draw_two () = List.take (List.permute colors) 2
```

For an element that is not equally likely, put it into the list more than once:

```ocaml
let weather () = List.random_element_exn ["sun"; "sun"; "sun"; "rain"]
```

## Random, but the same

The numbers are not really random.
They come from a calculation, which starts with a number called the *seed*, and the same seed gives the same numbers:

```ocaml
let roll_twice seed =
  Random.init seed;
  let first = die () in
  let second = die () in
  (first, second)
```

`;` does the first thing, and then goes on to the next.
The result is a [tuple][concept-tuples] with both numbers, and `roll_twice 42` always returns the same one.

- If a program does not choose a seed, `Base` uses another one in every run, so the numbers are different each time.
- With `Random.init 42`, you choose the seed yourself.
  This is useful for tests, and to find a mistake that shows up only with certain numbers.
- `Random.self_init ()` goes back to a seed that is different in each run.

The standard library has a module `Random` too, with a trap: it starts with the *same* seed in every run, until you call its `Random.self_init ()`.

Do not use `Random` for passwords, keys or anything else that must be a secret, since the numbers can be predicted.
Such programs need a library for cryptography.

## The order of evaluation

OCaml does not promise to calculate the elements of a [tuple][concept-tuples] from left to right.
In `(die (), die ())`, the second call may happen first.
Usually this does not matter for random numbers, but it does if you want the same results with the same seed.
The `let` expressions in `roll_twice` fix the order.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-random]: https://ocaml.org/p/base/latest/doc/base/Base/Random/index.html
