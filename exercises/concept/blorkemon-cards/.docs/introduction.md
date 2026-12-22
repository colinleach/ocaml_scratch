# Introduction

## Comparison

The operators `=`, `<` and `>` work only on integers.
For every other type, you say how its values are to be compared, with a function.

A *comparison function* takes two values, and returns an `int` that tells their order:

- a negative number, if the first comes before the second;
- 0, if they are in the same place;
- a positive number, if the first comes after the second.

The modules of the basic types have one, called `compare`:

```ocaml
Int.compare 3 5 (* => -1 *)
String.compare "pear" "apple" (* => 1 *)
Bool.compare false true (* => -1 *)
Bool.compare true true (* => 0 *)
```

Only the sign has a meaning, so check the result with `< 0` or `> 0`, not with `= 1`.

### Sorting

`List.sort` takes a comparison function with the label `~compare`, and puts the smallest element first:

```ocaml
List.sort [3; 1; 2] ~compare:Int.compare (* => [1; 2; 3] *)
```

`List.max_elt` finds the largest element.
It returns an [option][concept-options], since the [list][concept-lists] may be empty:

```ocaml
List.max_elt [3; 1; 2] ~compare:Int.compare (* => Some 3 *)
```

`List.min_elt` finds the smallest.

### Writing your own

Most comparison functions compare one part of a value:

```ocaml
type book = { title : string; pages : int }

let compare_by_pages a b = Int.compare a.pages b.pages
let compare_by_title a b = String.compare a.title b.title
```

```ocaml
let books =
  [ { title = "Emma"; pages = 474 };
    { title = "Candide"; pages = 112 };
    { title = "Animal Farm"; pages = 112 };
    { title = "Beloved"; pages = 324 } ]

let titles books = List.map books ~f:(fun book -> book.title)
```

```ocaml
titles (List.sort books ~compare:compare_by_title) (* => ["Animal Farm"; "Beloved"; "Candide"; "Emma"] *)
```

To sort in the opposite order, exchange the two arguments:

```ocaml
let longest_first a b = Int.compare b.pages a.pages
```

```ocaml
titles (List.sort books ~compare:longest_first) (* => ["Emma"; "Beloved"; "Candide"; "Animal Farm"] *)
```

### More than one key

Often a second comparison decides when the first finds no difference.
`Comparable.lexicographic` takes a list of comparison functions, and tries them in order until one does not return 0:

```ocaml
let by_pages_then_title =
  Comparable.lexicographic [compare_by_pages; compare_by_title]
```

```ocaml
titles (List.sort books ~compare:by_pages_then_title) (* => ["Animal Farm"; "Candide"; "Beloved"; "Emma"] *)
```

A `match` on the result of the first comparison does the same:

```ocaml
let by_pages_then_title a b =
  match compare_by_pages a b with
  | 0 -> compare_by_title a b
  | order -> order
```

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
