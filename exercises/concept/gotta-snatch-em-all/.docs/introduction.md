# Introduction

## Sets

A *set* is a collection in which each element is there at most once.
It answers the question "is this in the collection?" quickly.

### Making a set

```ocaml
let empty_set = Set.empty (module String)
let colors = Set.of_list (module String) ["red"; "green"; "blue"; "red"]
```

As for a [map][concept-maps], `(module String)` says how to compare the elements.
The type of `colors` is `Set.M(String).t`.

`"red"` is only once in the set.
`Set.to_list` returns the elements in order:

```ocaml
Set.to_list colors (* => ["blue"; "green"; "red"] *)
```

### Using a set

```ocaml
Set.mem colors "red" (* => true *)
Set.mem colors "pink" (* => false *)
Set.length colors (* => 3 *)
```

Like a [map][concept-maps], a set cannot be changed.
These functions return a new set:

```ocaml
Set.to_list (Set.add colors "pink") (* => ["blue"; "green"; "pink"; "red"] *)
Set.to_list (Set.remove colors "red") (* => ["blue"; "green"] *)
```

It is not an error to add an element that is there already, or to remove one that is not.

### Combining sets

```ocaml
let mine = Set.of_list (module Int) [1; 2; 3; 4]
let yours = Set.of_list (module Int) [3; 4; 5]
```

```ocaml
Set.to_list (Set.union mine yours) (* => [1; 2; 3; 4; 5] *)
Set.to_list (Set.inter mine yours) (* => [3; 4] *)
Set.to_list (Set.diff mine yours) (* => [1; 2] *)
```

- `Set.union` has the elements that are in at least one of the sets.
- `Set.inter`, the *intersection*, has those that are in both.
- `Set.diff`, the *difference*, has those that are in the first, but not in the second.

`Set.union_list` does the same as `Set.union`, but for a whole list of sets, and needs to know the module:

```ocaml
Set.to_list (Set.union_list (module Int) [mine; yours]) (* => [1; 2; 3; 4; 5] *)
```

### Splitting a set

`Set.filter` works as for lists.
`Set.partition_tf` returns two sets: the elements for which the function returns `true`, and the others.

```ocaml
let (even, odd) = Set.partition_tf mine ~f:(fun n -> n % 2 = 0)
```

```ocaml
Set.to_list even (* => [2; 4] *)
Set.to_list odd (* => [1; 3] *)
```

[concept-maps]: https://exercism.org/tracks/ocaml/concepts/maps
