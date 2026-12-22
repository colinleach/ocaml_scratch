# Introduction

## Lists

A *list* holds any number of values of the same type, in order:

```ocaml
let primes = [2; 3; 5; 7]
let colors = ["red"; "green"; "blue"]
```

The values, or *elements*, go between square brackets, with **semicolons** between them, not commas.
`[]` is the empty list.

The type of a list is written after the type of its elements, so `primes` is an `int list`, and `colors` is a `string list`.

### Adding to a list

`::` adds an element at the front of a list:

```ocaml
1 :: [2; 3] (* => [1; 2; 3] *)
```

A list cannot be changed.
`::` gives a new list, and the old one stays as it was.

`@` joins two lists:

```ocaml
[1; 2] @ [3; 4] (* => [1; 2; 3; 4] *)
```

### Functions for lists

The functions for lists are in the module `List`:

```ocaml
List.length primes (* => 4 *)
List.rev primes (* => [7; 5; 3; 2] *)
List.is_empty primes (* => false *)
```

An empty list has no first element, so `List.hd`, which is short for "head", returns an [option][concept-options]:

```ocaml
List.hd primes (* => Some 2 *)
List.hd (List.rev primes) (* => Some 7 *)
```

### Matching

Patterns for lists look like the lists themselves:

- `[]` matches the empty list;
- `[x]` matches a list with exactly one element, and `[x; y]` one with exactly two;
- `x :: rest` matches a list with at least one element, where `rest` is the list of the others.

```ocaml
let describe names =
  match names with
  | [] -> "nobody"
  | [name] -> name
  | [first; second] -> first ^ " and " ^ second
  | first :: _ -> first ^ " and others"
```

```ocaml
describe ["Ada"; "Grace"] (* => "Ada and Grace" *)
describe ["Ada"; "Grace"; "Barbara"] (* => "Ada and others" *)
```

The parts can be any kind of pattern, so `0 :: _` matches a list that starts with 0.

[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
