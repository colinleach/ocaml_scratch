# Introduction

## Maps

A *map* holds pairs of a *key* and a *value*, and finds the value for a key quickly.
A phone book is a map: the names are the keys, and the numbers are the values.
Each key is there at most once.

### Making a map

```ocaml
let empty_book = Map.empty (module String)
let phones = Map.of_alist_exn (module String) [("Ada", 1815); ("Grace", 1906)]
```

The list in the second line is called an *association list*, or *alist*: each element is a [tuple][concept-tuples] with a key and a value.
The ending `_exn` means that the function can raise an exception.
`Map.of_alist_exn` does so if a key is in the list twice.

A map keeps its keys in order, so it has to know how to compare them.
`(module String)` hands over the whole module `String`, which has a comparison function.
For integers as keys, write `(module Int)`.
You need this only to make a map.

The type of `phones` is `int Map.M(String).t`: a map with `int` values, whose keys are strings.

### Looking things up

`Map.find` returns an option, since the key may not be there:

```ocaml
Map.find phones "Ada" (* => Some 1815 *)
Map.find phones "Bob" (* => None *)
```

`Map.to_alist` turns a map into a list, in the order of the keys:

```ocaml
Map.to_alist phones (* => [("Ada", 1815); ("Grace", 1906)] *)
```

`Map.keys` returns only the keys.
They are strings here, so `String.concat` can join them into one string, with `~sep` between them:

```ocaml
String.concat ~sep:" and " (Map.keys phones) (* => "Ada and Grace" *)
```

### Changing a map

Like a [list][concept-lists], a map cannot be changed.
These functions return a new map, and leave the old one as it is:

```ocaml
let more_phones = Map.set phones ~key:"Edsger" ~data:1930
let fewer_phones = Map.remove phones "Ada"
```

```ocaml
Map.to_alist more_phones (* => [("Ada", 1815); ("Edsger", 1930); ("Grace", 1906)] *)
Map.to_alist fewer_phones (* => [("Grace", 1906)] *)
```

`Map.set` adds a key, or replaces the value of a key that is there already.

When the new value depends on the old one, use `Map.update`.
Its function gets the old value as an [option][concept-options], which is `None` if the key is not there yet:

```ocaml
let add_visit visits page =
  Map.update visits page ~f:(fun old ->
    match old with
    | None -> 1
    | Some count -> count + 1)
```

```ocaml
let visits = add_visit (add_visit (Map.empty (module String)) "home") "home"
```

```ocaml
Map.to_alist visits (* => [("home", 2)] *)
```

The accumulator of a [fold][concept-folds] can be a map, which is a common way to build one.

### Functions for whole maps

`Map.map` and `Map.filter` work like those for lists.
Their functions get the values:

```ocaml
let ages = Map.of_alist_exn (module String) [("Ann", 17); ("Bo", 35)]
```

```ocaml
Map.to_alist (Map.map ages ~f:(fun age -> age + 1)) (* => [("Ann", 18); ("Bo", 36)] *)
Map.to_alist (Map.filter ages ~f:(fun age -> age >= 18)) (* => [("Bo", 35)] *)
```

`Map.merge_skewed` puts two maps together.
Its function `~combine` decides what happens with a key that is in both.
It gets the key as well, with the label `~key`, and `~key:_` ignores it:

```ocaml
let monday = Map.of_alist_exn (module String) [("tea", 3); ("coffee", 5)]
let tuesday = Map.of_alist_exn (module String) [("tea", 4); ("milk", 1)]

let most = Map.merge_skewed monday tuesday ~combine:(fun ~key:_ a b -> Int.max a b)
```

```ocaml
Map.to_alist most (* => [("coffee", 5); ("milk", 1); ("tea", 4)] *)
```

[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
