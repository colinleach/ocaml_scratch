# Introduction

## Recursion

A *recursive* function is one that calls itself.
In OCaml, recursion is the basic way to repeat something.

A recursive function is defined with `let rec`:

```ocaml
let rec factorial n =
  if n <= 1 then 1 else n * factorial (n - 1)
```

```ocaml
factorial 5 (* => 120 *)
```

Without `rec`, OCaml reports that `factorial` is an "Unbound value".

Every recursive function needs both of these:

- a *base case*, which gives a result without another call;
- a *recursive case*, which calls the function with a smaller problem.

If there is no base case, or the calls never reach it, the function never finishes, or it stops with a `Stack_overflow` exception.

### Recursion over a list

A [list][concept-lists] is either empty, or an element in front of a shorter list.
A function that goes through a list has a case for each, and calls itself with the shorter list:

```ocaml
let rec product numbers =
  match numbers with
  | [] -> 1
  | first :: rest -> first * product rest
```

This is how the result comes about:

```text
product [2; 3; 7]
= 2 * product [3; 7]
= 2 * (3 * product [7])
= 2 * (3 * (7 * product []))
= 2 * (3 * (7 * 1))
= 42
```

To write such a function, assume that the call for `rest` gives the right result, and work out what is left to do with `first`.

A function can treat some elements differently, or stop before the end of the list:

```ocaml
let rec has_negative numbers =
  match numbers with
  | [] -> false
  | first :: _ when first < 0 -> true
  | _ :: rest -> has_negative rest
```

```ocaml
has_negative [3; -1; 4] (* => true *)
has_negative [] (* => false *)
```

### Building a list

The result can be a list too.
The recursive call gives the rest of the result, and `::` puts the new element in front of it:

```ocaml
let rec double_all numbers =
  match numbers with
  | [] -> []
  | first :: rest -> (2 * first) :: double_all rest
```

```ocaml
double_all [1; 2; 3] (* => [2; 4; 6] *)
```

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
