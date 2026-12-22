# About

A *set* is a collection in which each element is there at most once.
It answers the question "is this in the collection?" quickly, even when it is large.

## Making a set

```ocaml
let empty_set = Set.empty (module String)
let colors = Set.of_list (module String) ["red"; "green"; "blue"; "red"]
```

As for a [map][concept-maps], `(module String)` says how to compare the elements.
For integers, write `(module Int)`.

`"red"` is in the [list][concept-lists] twice, and only once in the set.
Turning a list into a set and back removes the duplicates, and sorts the elements:

```ocaml
Set.to_list colors (* => ["blue"; "green"; "red"] *)
```

The type of `colors` is written `Set.M(String).t`.
In messages, you will see the long form `(string, String.comparator_witness) Set.t`.

## Using a set

```ocaml
Set.mem colors "red" (* => true *)
Set.mem colors "pink" (* => false *)
Set.length colors (* => 3 *)
Set.is_empty empty_set (* => true *)
```

`Set.mem` asks whether an element is in the set.

Like a map, a set cannot be changed.
These functions return a new set:

```ocaml
Set.to_list (Set.add colors "pink") (* => ["blue"; "green"; "pink"; "red"] *)
Set.to_list (Set.add colors "red") (* => ["blue"; "green"; "red"] *)
Set.to_list (Set.remove colors "red") (* => ["blue"; "green"] *)
Set.to_list (Set.remove colors "pink") (* => ["blue"; "green"; "red"] *)
```

It is not an error to add an element that is there already, or to remove one that is not.

## Comparing and combining sets

```ocaml
let mine = Set.of_list (module Int) [1; 2; 3; 4]
let yours = Set.of_list (module Int) [3; 4; 5]
```

| Function               | Elements of the result           | For `mine` and `yours` |
| ---------------------- | -------------------------------- | ---------------------- |
| `Set.union mine yours` | in at least one of them          | 1, 2, 3, 4, 5          |
| `Set.inter mine yours` | in both (*intersection*)         | 3, 4                   |
| `Set.diff mine yours`  | in the first only (*difference*) | 1, 2                   |

The order of the arguments matters only for `Set.diff`:

```ocaml
Set.to_list (Set.diff mine yours) (* => [1; 2] *)
Set.to_list (Set.diff yours mine) (* => [5] *)
```

Some functions compare two sets, and return a `bool`:

```ocaml
Set.is_subset (Set.of_list (module Int) [3; 4]) ~of_:mine (* => true *)
Set.are_disjoint mine yours (* => false *)
Set.equal mine (Set.of_list (module Int) [4; 3; 2; 1]) (* => true *)
```

- `Set.is_subset a ~of_:b` asks whether all the elements of `a` are in `b` too.
  The label ends with an underscore, since `of` is a word of the language.
- `Set.are_disjoint` asks whether they have nothing in common.
- `Set.equal` compares the elements.
  The standard library's `=` does not work for sets: it raises an [exception][concept-exceptions].

For a whole list of sets, there is `Set.union_list`:

```ocaml
Set.to_list (Set.union_list (module Int) [mine; yours; Set.of_list (module Int) [9]])
(* => [1; 2; 3; 4; 5; 9] *)
```

For an intersection of many sets, use a [fold][concept-folds] with `Set.inter`.
It has to start with one of the sets: an empty set at the start would make every result empty.

## Functions for whole sets

Many functions have the same names as for lists: `Set.filter`, `Set.exists`, `Set.for_all`, `Set.count`, `Set.find` and `Set.fold`.
`Set.partition_tf` splits a set into two, those for which the function returns `true`, and the others:

```ocaml
let (even, odd) = Set.partition_tf mine ~f:(fun n -> n % 2 = 0)
```

```ocaml
Set.to_list even (* => [2; 4] *)
Set.to_list odd (* => [1; 3] *)
```

`Set.map` needs a module again, since the results may have another type:

```ocaml
Set.to_list (Set.map (module String) mine ~f:Int.to_string)
(* => ["1"; "2"; "3"; "4"] *)
```

The new set can be smaller, if several elements have the same result.

## Set, list or map?

- Use a list when the order matters, or an element can be there more than once.
- Use a set when you want to know *whether* something is there, or to compare collections.
  `List.mem` has to look at every element, and `Set.mem` only at a few.
- Use a map when there is something to store for each element.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-maps]: https://exercism.org/tracks/ocaml/concepts/maps
