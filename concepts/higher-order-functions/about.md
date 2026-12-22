# About

In OCaml, a function is a value, like a number or a string.
It can have a name, be stored in a [list][concept-lists], be given to another function, and be the result of one.

A *higher-order function* is one that takes a function as an argument, or returns one.

## Taking a function as an argument

```ocaml
let twice f x = f (f x)

let triple n = 3 * n
```

```ocaml
twice triple 2 (* => 18 *)
twice String.uppercase "hello" (* => "HELLO" *)
```

`f` is a parameter like any other, and `f x` calls whatever function it holds.
When `triple` is given as an argument, it is written without arguments of its own, since it is not called yet.

The type of a function argument is in parentheses.
A function of type `(int -> bool) -> int list -> int list` takes two arguments: a function from `int` to `bool`, and a list.

## Anonymous functions

A small function that is needed only once does not need a name.
`fun` makes a function on the spot:

```ocaml
fun n -> 3 * n
```

```ocaml
twice (fun n -> 3 * n) 2 (* => 18 *)
```

The parentheses are needed around it when it is an argument.
With more than one parameter, it is `fun x y -> x + y`.

These two definitions mean the same:

```ocaml
let add x y = x + y
let add = fun x y -> x + y
```

`function`, with several cases, also makes an anonymous function:

```ocaml
twice (function 0 -> 100 | n -> n + 1) 0 (* => 101 *)
```

## Functions for lists

Most uses of recursion over a list follow one of a few plans.
The module [`List`][ref-base-list] has a function for each, which takes the part that differs as a function.
In `Base`, this argument has the label `~f`:

```ocaml
let numbers = [1; 2; 3; 4; 5; 6]
let is_even n = n % 2 = 0
```

| Call                                    | Result         | Meaning                                      |
| --------------------------------------- | -------------- | -------------------------------------------- |
| `List.map [1; 2] ~f:triple`             | `[3; 6]`       | the result of the function for each element  |
| `List.filter numbers ~f:is_even`        | `[2; 4; 6]`    | the elements for which it returns `true`     |
| `List.for_all numbers ~f:is_even`       | `false`        | does it return `true` for every element?     |
| `List.exists numbers ~f:is_even`        | `true`         | does it return `true` for at least one?      |
| `List.count numbers ~f:is_even`         | `3`            | for how many does it return `true`?          |
| `List.find numbers ~f:is_even`          | `Some 2`       | the first element for which it is `true`     |

With an anonymous function, the parentheses follow the label directly:

```ocaml
List.map numbers ~f:(fun n -> n * n) (* => [1; 4; 9; 16; 25; 36] *)
List.filter numbers ~f:(fun n -> n > 4) (* => [5; 6] *)
```

A function that returns a `bool`, like `is_even`, is called a *predicate*.

These functions do not change the list, but return a new value.
`List.map` can change the type of the elements, and `List.filter` cannot:

```ocaml
List.map numbers ~f:Int.to_string (* => ["1"; "2"; "3"; "4"; "5"; "6"] *)
```

For the empty list, `List.for_all` returns `true`, whatever the function is, since there is no element that breaks the rule.
`List.exists` returns `false`.

### More of them

`List.filter_map` does two things in one step.
Its function returns an [option][concept-options]: `Some` for a new element, and `None` to leave the element out:

```ocaml
List.filter_map ["3"; "x"; "5"] ~f:Int.of_string_opt (* => [3; 5] *)
```

`List.mapi` gives the function the position of each element too, counting from 0:

```ocaml
List.mapi ["a"; "b"] ~f:(fun i s -> s ^ Int.to_string i) (* => ["a0"; "b1"] *)
```

`List.partition_tf` splits a list in two, and returns a [tuple][concept-tuples]:

```ocaml
List.partition_tf numbers ~f:is_even (* => ([2; 4; 6], [1; 3; 5]) *)
```

`List.concat_map` is for a function that returns a list for each element, and joins the lists:

```ocaml
List.concat_map [1; 2; 3] ~f:(fun n -> [n; n]) (* => [1; 1; 2; 2; 3; 3] *)
```

`List.iter` is for a function that *does* something, such as printing, and returns nothing useful.

To combine all the elements into one value, see the [Folds concept][concept-folds].

## Closures

A function can use the names that are visible where it is written, even when it is called somewhere else:

```ocaml
let longer_than limit words =
  List.filter words ~f:(fun word -> String.length word > limit)
```

```ocaml
longer_than 3 ["a"; "list"; "of"; "words"] (* => ["list"; "words"] *)
```

`List.filter` knows nothing about `limit`, but the function remembers it.
Such a function is called a *closure*.

This is what makes these functions so useful.
`List.filter` calls its function with one argument only, the element, and everything else that is needed comes in this way.

## Returning a function

```ocaml
let multiplier factor = fun n -> factor * n
```

```ocaml
let double = multiplier 2
```

```ocaml
double 21 (* => 42 *)
```

The [Currying concept][concept-currying] shows that every OCaml function with two parameters works like this.

## Recursion, or a function from `List`?

Use a function from `List` where one fits.
It says at a glance what happens: a `List.map` gives as many elements as there were before, and a `List.filter` gives some of the old ones.
A recursive function could do anything, so the reader has to study it.

Recursion is still the way for anything that does not fit, such as looking at two neighboring elements at a time.

[concept-currying]: https://exercism.org/tracks/ocaml/concepts/currying
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-list]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html
