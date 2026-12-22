# Introduction

## Hash Tables

A *hash table* finds a value by its key, like a [map][concept-maps].
The difference is that a hash table can be changed.

### Making a hash table

```ocaml
let stock : (string, int) Hashtbl.t = Hashtbl.create (module String)
let prices = Hashtbl.of_alist_exn (module String) [("apple", 30); ("pear", 45)]
```

The first is empty, and the second starts with two keys.
The ending `_exn` means that the function can raise an exception: here, if a key is in the [list][concept-lists] twice.
Both have the type `(string, int) Hashtbl.t`, with the type of the keys first, and then that of the values.
For the empty one, the type is written out, because there is no value yet that shows it.

### Looking things up

```ocaml
Hashtbl.find prices "pear" (* => Some 45 *)
Hashtbl.find prices "plum" (* => None *)
Hashtbl.mem prices "pear" (* => true *)
Hashtbl.length prices (* => 2 *)
```

`Hashtbl.to_alist` returns a list of all the keys and values, in *no particular order*.
Sort it if the order matters.

### Changing it

These functions change the table, and return `()`:

```ocaml
Hashtbl.set stock ~key:"apple" ~data:10;
Hashtbl.set stock ~key:"pear" ~data:4;
Hashtbl.set stock ~key:"apple" ~data:12;
Hashtbl.remove stock "pear";
Hashtbl.find stock "apple"
(* => Some 12 *)
```

`Hashtbl.set` adds a key, or replaces its value.
`Hashtbl.remove` does nothing if the key is not there.

A function gets the table itself, not a copy, so everybody who has the table sees the change.

When the new value depends on the old one, use `Hashtbl.update`.
As for [maps][concept-maps], its function gets an [option][concept-options], which is `None` if the key is not there:

```ocaml
let count_visit visits page =
  Hashtbl.update visits page ~f:(fun old ->
    match old with
    | None -> 1
    | Some count -> count + 1)
```

```ocaml
let visits = Hashtbl.create (module String)
```

```ocaml
count_visit visits "home";
count_visit visits "home";
Hashtbl.find visits "home"
(* => Some 2 *)
```

### Map or hash table?

A [map][concept-maps] is the better choice most of the time, since nothing changes behind your back.
Use a hash table when a large collection changes all the time, and only the latest state matters.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-maps]: https://exercism.org/tracks/ocaml/concepts/maps
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
