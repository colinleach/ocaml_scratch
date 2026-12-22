# About

A *list* holds any number of values of the same type, in order.
It is the most used collection in OCaml.

```ocaml
let primes = [2; 3; 5; 7]
let colors = ["red"; "green"; "blue"]
let nothing = []
```

The values, or *elements*, go between square brackets, with **semicolons** between them.
Commas are for tuples, so `[2, 3]` is a list with a single element, the [tuple][concept-tuples] `(2, 3)`.
The compiler does not complain about it where you write it, but only where you use it.

## Types

The type of a list is written after the type of its elements: `int list` or `string list`.
All elements must have the same type:

```text
1 | [1; "a"]
        ^^^
Error: This constant has type string/2 but an expression was expected of type
         int/2
```

To mix several kinds of value, define a [variant][concept-variants] for them.

The type does not say how long the list is.
A list with any number of integers, even none, is an `int list`.

## How a list is built

A list is one of two things:

- `[]`, the empty list;
- `first :: rest`, an element in front of another list.

`::` is pronounced "cons", for *construct*.
It adds one element at the front:

```ocaml
1 :: [2; 3] (* => [1; 2; 3] *)
1 :: 2 :: 3 :: [] (* => [1; 2; 3] *)
```

The square brackets are only a shorter way to write the second line.

The left side of `::` is an element, and the right side is a list.
So it cannot add at the end: `[1; 2] :: 3` is a type error.

The first element is called the *head* of the list, and the list of all the others is the *tail*.

### Lists never change

`::` does not change the list on its right.
It makes a new list, whose tail is the old one:

```ocaml
let more_colors = "yellow" :: colors
```

```ocaml
List.length more_colors (* => 4 *)
List.length colors (* => 3 *)
```

Nothing is copied: both lists share the three old elements.
This is safe because no list can change.

### What is fast and what is slow

A list is a [linked list][wiki-linked-list], where each element knows only the next one.

- Adding or removing an element at the front is fast, however long the list is.
- Anything else has to walk along the list from the front, including finding its length, its last element, or element number 1000.

So OCaml code builds lists from the front.
When you need to jump to any position, use an array, from the [Arrays concept][concept-arrays].

`@` joins two lists, and has to copy the first one:

```ocaml
[1; 2] @ [3; 4] (* => [1; 2; 3; 4] *)
```

`list @ [x]` adds an element at the end, but it is slow if it is done again and again.

## Matching

Patterns for lists look like the lists themselves:

| Pattern          | Matches                                                   |
| ---------------- | --------------------------------------------------------- |
| `[]`             | the empty list                                            |
| `[x]`            | a list with exactly one element                           |
| `[x; y]`         | a list with exactly two elements                          |
| `x :: rest`      | a list with at least one element                          |
| `x :: y :: rest` | a list with at least two elements                         |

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

`rest` in `x :: rest` is a list, which may be empty.

The parts can be patterns too, so `0 :: _` is a list that starts with 0, and `[_; "b"]` is a list of two strings, the second of which is `"b"`.

As always, the compiler warns when a list has no case.
It shows an example.
Without its last two cases, `describe` has none for a list with two or more elements:

```text
Here is an example of a case that is not matched: name::_::_
```

A pattern can look only at a fixed number of elements at the front.
To deal with every element, use a function from the module `List`, or [recursion][concept-recursion].

## Functions for lists

The functions are in the module [`List`][ref-base-list]:

| Call                                | Result           |
| ----------------------------------- | ---------------- |
| `List.length [5; 6; 7]`             | `3`              |
| `List.is_empty []`                  | `true`           |
| `List.rev [5; 6; 7]`                | `[7; 6; 5]`      |
| `List.take [5; 6; 7] 2`             | `[5; 6]`         |
| `List.drop [5; 6; 7] 2`             | `[7]`            |
| `List.concat [[1]; [2; 3]]`         | `[1; 2; 3]`      |
| `List.range 1 5`                    | `[1; 2; 3; 4]`   |

`List.range` stops before its second number.

A list may be too short for some questions.
With `Base`, the functions for them return options:

```ocaml
List.hd [5; 6; 7] (* => Some 5 *)
List.tl [5; 6; 7] (* => Some [6; 7] *)
List.last [5; 6; 7] (* => Some 7 *)
List.nth [5; 6; 7] 1 (* => Some 6 *)
List.hd (List.drop [5; 6; 7] 3) (* => None *)
```

`hd` is short for head, and `tl` for tail.
Positions are counted from 0.

There are also `List.hd_exn` and others, which raise an [exception][concept-exceptions], but a `match` is nearly always better.

### Finding and comparing

`List.mem` tells whether a list has a certain element.
It has to know how to compare two elements, so it takes a function for that, with the label `~equal`:

```ocaml
List.mem primes 5 ~equal:Int.equal (* => true *)
List.mem colors "pink" ~equal:String.equal (* => false *)
```

`List.equal` compares two whole lists, and takes the function first:

```ocaml
List.equal Int.equal [1; 2] [1; 2] (* => true *)
```

### Lists and strings

```ocaml
String.concat ~sep:", " colors (* => "red, green, blue" *)
String.split "a-b-c" ~on:'-' (* => ["a"; "b"; "c"] *)
```

`'-'`, in single quotes, is a single character.

Many more functions apply another function to every element.
See the concepts about [higher-order functions][concept-higher-order-functions] and [folds][concept-folds].

[concept-arrays]: https://exercism.org/tracks/ocaml/concepts/arrays
[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-higher-order-functions]: https://exercism.org/tracks/ocaml/concepts/higher-order-functions
[concept-recursion]: https://exercism.org/tracks/ocaml/concepts/recursion
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
[ref-base-list]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html
[wiki-linked-list]: https://en.wikipedia.org/wiki/Linked_list
