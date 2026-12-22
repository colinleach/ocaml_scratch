# About

A *map* holds pairs of a *key* and a *value*, and finds the value for a key quickly.
It is similar to a dictionary in Python, or an associative array in PHP.
But it cannot be changed, and its keys are always sorted.
A phone book is a map: the names are the keys, and the numbers are the values.

Each key is in a map at most once.
All the keys have the same type, and so do all the values.

## Making a map

```ocaml
let empty_book = Map.empty (module String)
let phones = Map.of_alist_exn (module String) [("Ada", 1815); ("Grace", 1906)]
```

`Map.of_alist_exn` takes an *association list*: a [list][concept-lists] of tuples, each with a key and a value.
As its name says, it raises an [exception][concept-exceptions] if a key is there twice.

### What is `(module String)`?

A map keeps its keys in order, so it has to know how to compare them.
The module `String` has a comparison function for strings, and `(module String)` hands over the whole module as an argument.
For integers as keys, write `(module Int)`.

You need this only to make a map.
Afterwards, the map remembers how to compare its keys.

## The type

The type of `phones` is written `int Map.M(String).t`: a map with `int` values, whose keys are strings.
The type of the values comes first, as in `int list`, and the module of the keys is in the middle.

In messages, you will see the long form `(string, int, String.comparator_witness) Map.t`.
Its third part makes sure that two maps with a different order for their keys cannot be mixed up.

It is common to give such a type a shorter name:

```ocaml
type phone_book = int Map.M(String).t
```

## Looking things up

```ocaml
Map.find phones "Ada" (* => Some 1815 *)
Map.find phones "Bob" (* => None *)
Map.mem phones "Ada" (* => true *)
Map.length phones (* => 2 *)
```

`Map.find` returns an [option][concept-options], since the key may not be there.
`Map.find_exn` raises an exception in this case.

To see what is in a map, turn it into a list.
The keys are always in order:

```ocaml
Map.to_alist phones (* => [("Ada", 1815); ("Grace", 1906)] *)
Map.keys phones (* => ["Ada"; "Grace"] *)
Map.data phones (* => [1815; 1906] *)
```

## Changing a map

Like a list, a map cannot be changed.
These functions return a new map, and leave the old one as it is:

```ocaml
let more_phones = Map.set phones ~key:"Edsger" ~data:1930
let fewer_phones = Map.remove phones "Ada"
```

```ocaml
Map.keys more_phones (* => ["Ada"; "Edsger"; "Grace"] *)
Map.keys fewer_phones (* => ["Grace"] *)
Map.keys phones (* => ["Ada"; "Grace"] *)
```

`Map.set` adds a key, or replaces the value of a key that is there already.
The new map shares most of its parts with the old one, so this is fast, even for a large map.

If you forget to use the result, nothing happens.
The compiler warns about it, since the result is not `()`.

### Depending on the old value

`Map.update` takes a function from the old value to the new one.
The old value is an option, which is `None` if the key is not there yet:

```ocaml
let count_words words =
  List.fold words ~init:(Map.empty (module String)) ~f:(fun counts word ->
    Map.update counts word ~f:(fun old ->
      match old with
      | None -> 1
      | Some count -> count + 1))
```

```ocaml
Map.to_alist (count_words ["to"; "be"; "or"; "not"; "to"; "be"])
(* => [("be", 2); ("not", 1); ("or", 1); ("to", 2)] *)
```

Building a map with a [fold][concept-folds] is a very common pattern: the accumulator is the map so far.

`Map.change` is similar, but its function returns an option too, so it can also remove the key, with `None`.

## Functions for whole maps

Many functions have the same names as for lists.
Their functions get only the values:

```ocaml
let ages = Map.of_alist_exn (module String) [("Ann", 17); ("Bo", 35); ("Cy", 52)]
```

```ocaml
Map.to_alist (Map.map ages ~f:(fun age -> age + 1)) (* => [("Ann", 18); ("Bo", 36); ("Cy", 53)] *)
Map.to_alist (Map.filter ages ~f:(fun age -> age >= 18)) (* => [("Bo", 35); ("Cy", 52)] *)
Map.exists ages ~f:(fun age -> age > 60) (* => false *)
```

When the key matters too, use `Map.mapi` or `Map.filteri`, whose functions get the labelled arguments `~key` and `~data`.
`Map.fold` has them as well, and the accumulator comes last:

```ocaml
Map.fold ages ~init:0 ~f:(fun ~key:_ ~data total -> total + data) (* => 104 *)
```

`Map.merge_skewed` puts two maps together.
Its function `~combine` decides what happens with a key that is in both:

```ocaml
let monday = Map.of_alist_exn (module String) [("tea", 3); ("coffee", 5)]
let tuesday = Map.of_alist_exn (module String) [("tea", 4); ("milk", 1)]

let both_days =
  Map.merge_skewed monday tuesday ~combine:(fun ~key:_ a b -> a + b)
```

```ocaml
Map.to_alist both_days (* => [("coffee", 5); ("milk", 1); ("tea", 7)] *)
```

## Duplicate keys

`Map.of_alist_exn` does not accept a list with the same key twice.
Two other functions do:

- `Map.of_alist_reduce` combines the values with a function;
- `Map.of_alist_multi` gives each key a list of all its values.

```ocaml
let pets = [("cat", 1); ("dog", 2); ("cat", 3)]
```

```ocaml
Map.to_alist (Map.of_alist_reduce (module String) pets ~f:( + )) (* => [("cat", 4); ("dog", 2)] *)
Map.to_alist (Map.of_alist_multi (module String) pets) (* => [("cat", [1; 3]); ("dog", [2])] *)
```

## Your own type as a key

Any type can be a key, if its module has a *comparator*.
`Comparator.Make` makes one from two functions: `compare`, and `sexp_of_t`, which turns a value into a form that can be shown in messages:

```ocaml
module Color = struct
  module T = struct
    type t = Red | Blue

    let to_int = function Red -> 0 | Blue -> 1
    let compare a b = Int.compare (to_int a) (to_int b)
    let sexp_of_t color = Int.sexp_of_t (to_int color)
  end

  include T
  include Comparator.Make (T)
end

let names = Map.of_alist_exn (module Color) [(Color.Blue, "sky")]
```

```ocaml
Map.find names Color.Blue (* => Some "sky" *)
```

`Red` and `Blue` are the constructors of a [variant][concept-variants].
The concepts about [modules][concept-modules] and [functors][concept-functors] explain how the rest works.

## Other choices

For a handful of pairs, an association list is enough, and [`List.Assoc`][ref-base-list-assoc] has functions for it.
A *hash table* is similar to a map, but can be changed.
See the [Hash Tables concept][concept-hash-tables].

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-functors]: https://exercism.org/tracks/ocaml/concepts/functors
[concept-hash-tables]: https://exercism.org/tracks/ocaml/concepts/hash-tables
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
[ref-base-list-assoc]: https://ocaml.org/p/base/latest/doc/base/Base/List/Assoc/index.html
