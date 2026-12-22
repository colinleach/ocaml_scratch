# About

With `Base`, the operators `=`, `<`, `>` and the others work only on integers.
For every other type, you say how its values are to be compared, with a function.

## Comparison functions

A *comparison function* takes two values, and returns an `int` that tells their order:

| Result   | Meaning                           |
| -------- | --------------------------------- |
| negative | the first comes before the second |
| 0        | they are in the same place        |
| positive | the first comes after the second  |

The modules of the basic types have one, called `compare`:

```ocaml
Int.compare 3 5 (* => -1 *)
Int.compare 5 5 (* => 0 *)
String.compare "pear" "apple" (* => 1 *)
Bool.compare false true (* => -1 *)
```

Only the sign has a meaning.
Many functions return just -1, 0 and 1, but do not rely on that: check with `< 0` or `> 0`.

For strings, the order is that of the characters' numbers, so all capital letters come before all small ones:

```ocaml
String.compare "Zebra" "ant" (* => -1 *)
String.Caseless.compare "Zebra" "ant" (* => 1 *)
```

`String.Caseless` does not look at the difference.

## Equality

`equal` is for when only equality matters:

```ocaml
String.equal "a" "a" (* => true *)
List.equal Int.equal [1; 2] [1; 2] (* => true *)
Option.equal Int.equal (Some 1) None (* => false *)
```

A [list][concept-lists] can be compared only if its elements can, so `List.equal` takes a function for the elements first.
`List.compare` and `Option.compare` work in the same way.

## Using a comparison function

`List.sort` takes the function with the label `~compare`:

```ocaml
List.sort [3; 1; 2] ~compare:Int.compare (* => [1; 2; 3] *)
List.sort ["pear"; "fig"; "apple"] ~compare:String.compare (* => ["apple"; "fig"; "pear"] *)
```

The result starts with the smallest element.
Elements that compare as equal keep their order.

`List.max_elt` and `List.min_elt` find the largest and the smallest element.
They return an [option][concept-options], since the list may be empty:

```ocaml
List.max_elt [3; 1; 2] ~compare:Int.compare (* => Some 3 *)
List.min_elt [] ~compare:Int.compare (* => None *)
```

`List.dedup_and_sort` also removes elements that are there twice:

```ocaml
List.dedup_and_sort [3; 1; 3] ~compare:Int.compare (* => [1; 3] *)
```

## Writing your own

Many comparison functions compare one part of a value, a *key*:

```ocaml
type book = { title : string; pages : int }

let compare_by_pages a b = Int.compare a.pages b.pages
```

```ocaml
let books =
  [ { title = "Emma"; pages = 474 };
    { title = "Animal Farm"; pages = 112 };
    { title = "Beloved"; pages = 324 };
    { title = "Candide"; pages = 112 } ]

let titles books = List.map books ~f:(fun book -> book.title)
```

`|>`, from the [Pipelines concept][concept-pipelines], passes a value on to the next function:

```ocaml
books |> List.sort ~compare:compare_by_pages |> titles (* => ["Animal Farm"; "Candide"; "Beloved"; "Emma"] *)
```

[`Comparable.lift`][ref-base-comparable] makes such a function out of one for the key:

```ocaml
let compare_by_title = Comparable.lift String.compare ~f:(fun book -> book.title)
```

```ocaml
books |> List.sort ~compare:compare_by_title |> titles (* => ["Animal Farm"; "Beloved"; "Candide"; "Emma"] *)
```

### The other way around

To sort from the largest to the smallest, exchange the two arguments:

```ocaml
let longest_first a b = Int.compare b.pages a.pages
```

```ocaml
books |> List.sort ~compare:longest_first |> titles (* => ["Emma"; "Beloved"; "Animal Farm"; "Candide"] *)
```

`Comparable.reverse compare_by_pages` does the same for any comparison function.
For integers, there is `Int.descending`.

Do not multiply the result by -1, or subtract two numbers to compare them: with very large numbers, the result can overflow.

### More than one key

Often a second key decides when the first is the same.
You can write this with a `match`:

```ocaml
let by_pages_then_title a b =
  match Int.compare a.pages b.pages with
  | 0 -> String.compare a.title b.title
  | order -> order
```

`Comparable.lexicographic` takes a list of comparison functions, and tries them in order until one does not return 0:

```ocaml
let by_pages_then_title =
  Comparable.lexicographic [compare_by_pages; compare_by_title]
```

```ocaml
books |> List.sort ~compare:by_pages_then_title |> titles (* => ["Animal Farm"; "Candide"; "Beloved"; "Emma"] *)
```

## A result with names

If you find `-1` and `1` hard to read, `Ordering.of_int` turns the result into a [variant][concept-variants]:

```ocaml
let describe_order a b =
  match Ordering.of_int (Int.compare a b) with
  | Less -> "smaller"
  | Equal -> "the same"
  | Greater -> "larger"
```

```ocaml
describe_order 3 5 (* => "smaller" *)
```

## What about comparing anything with anything?

OCaml's standard library has a `compare`, and an `=`, that work on values of any type.
They look at how the values are stored in memory, without knowing what they mean.
This is called *polymorphic comparison*.

`Base` hides these functions, for good reasons:

- They can give a wrong answer, for example for two sets of the standard library with the same elements that were built in a different order.
- They raise an [exception][concept-exceptions] for functions.
- They are slower than a function for one type.

If you really want them, they are in the module `Poly`:

```ocaml
Poly.equal (1, "a") (1, "a") (* => true *)
Poly.compare [1; 2] [1; 3] (* => -1 *)
```

You may see code by others that uses `Poly.( = )`, or that has no `open Base` and uses `=` everywhere.

## In larger programs

Writing comparison functions by hand is dull, and it is easy to forget a field.
With the tools `ppx_compare` or `ppx_deriving`, you write `[@@deriving compare, equal]` after a type, and they write the functions for you.

To use your own type as the key of a map, or in a set, it needs a comparison function that belongs to its module.
See the [Maps concept][concept-maps].

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-maps]: https://exercism.org/tracks/ocaml/concepts/maps
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-pipelines]: https://exercism.org/tracks/ocaml/concepts/pipelines
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
[ref-base-comparable]: https://ocaml.org/p/base/latest/doc/base/Base/Comparable/index.html
