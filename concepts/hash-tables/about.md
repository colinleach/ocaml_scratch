# About

A *hash table* finds a value by its key, like a [map][concept-maps].
The difference is that a hash table can be changed.

## Making a hash table

```ocaml
let stock = Hashtbl.create (module String)
```

`(module String)` says that the keys are strings.
The type of the values is not known yet: the compiler finds it out when the first value goes in.

To start with some values, there is `Hashtbl.of_alist_exn`:

```ocaml
let prices = Hashtbl.of_alist_exn (module String) [("apple", 30); ("pear", 45)]
```

The type of `prices` is `(string, int) Hashtbl.t`, with the keys first and then the values.

## Changing it

These functions change the table, and return `()`:

```ocaml
Hashtbl.set stock ~key:"apple" ~data:10;
Hashtbl.set stock ~key:"pear" ~data:4;
Hashtbl.set stock ~key:"apple" ~data:12;
Hashtbl.remove stock "pear";
Hashtbl.find stock "apple"
(* => Some 12 *)
```

- `Hashtbl.set` adds a key, or replaces its value.
- `Hashtbl.remove` removes a key, and does nothing if it is not there.
- `Hashtbl.clear` removes everything.

As with a [reference][concept-references], everybody who has the table sees the change, since a function gets the table itself, and not a copy.
`Hashtbl.copy` makes a separate table.

### Depending on the old value

`Hashtbl.update` takes a function from the old value to the new one.
The old value is an [option][concept-options], which is `None` if the key is not there.
`List.iter`, in this example, calls a function for each element of a [list][concept-lists]:

```ocaml
let count_words words =
  let counts = Hashtbl.create (module String) in
  List.iter words ~f:(fun word ->
    Hashtbl.update counts word ~f:(fun old ->
      match old with
      | None -> 1
      | Some count -> count + 1));
  counts
```

```ocaml
Hashtbl.find (count_words ["to"; "be"; "or"; "not"; "to"; "be"]) "be" (* => Some 2 *)
```

Counting is so common that there is a function for it: `Hashtbl.incr counts word` does the same.

With `Hashtbl.change`, the function returns an option too, so that `None` removes the key.

## Looking things up

```ocaml
Hashtbl.find prices "pear" (* => Some 45 *)
Hashtbl.find prices "plum" (* => None *)
Hashtbl.mem prices "pear" (* => true *)
Hashtbl.length prices (* => 2 *)
```

`Hashtbl.find_exn` raises an [exception][concept-exceptions] if the key is not there.

`Hashtbl.to_alist`, `Hashtbl.keys` and `Hashtbl.data` return lists, in **no particular order**.
Sort the list if the order matters:

```ocaml
let sorted_keys table = List.sort (Hashtbl.keys table) ~compare:String.compare
```

```ocaml
sorted_keys prices (* => ["apple"; "pear"] *)
```

## Remembering results

`Hashtbl.find_or_add` looks up a key.
If it is not there, it calls the function `~default`, stores the result, and returns it.
This makes it easy to do some slow work only once for each key, which is called *memoization*:

```ocaml
let calls = ref 0

let slow_square n =
  Int.incr calls;
  n * n

let cache = Hashtbl.create (module Int)

let square n = Hashtbl.find_or_add cache n ~default:(fun () -> slow_square n)
```

```ocaml
let results = [square 12; square 12; square 12]
```

```ocaml
(results, !calls)
(* => ([144; 144; 144], 1) *)
```

## Map or hash table?

|                    | Map                             | Hash table               |
| ------------------ | ------------------------------- | ------------------------ |
| Changing           | returns a new map               | changes the table        |
| Old version        | still there                     | lost                     |
| Order of the keys  | sorted                          | none                     |
| Keys               | must be comparable              | must have a hash function |
| Speed              | fast                            | usually faster           |

A map is the better choice most of the time.
Nothing changes behind your back, and tests are easier to write.
Use a hash table when a large collection changes all the time, and only the latest state matters.

`Hashtbl.iter` calls a function for each value.
Do not change a table while you go through it in this way: this raises an exception, even if you only replace a value.

## How it works

A *hash function* turns a key into a number, which says where in the table its value is stored.
So there is no need to compare the key with many others.
Two keys may have the same number, and the table takes care of that.

The modules of the usual key types, such as `String`, `Int` and `Char`, have a hash function.
Your own type needs the functions `hash`, `compare` and `sexp_of_t` in its module.

The standard library also has a [`Hashtbl`][ref-stdlib-hashtbl], which is different in several ways.
For example, adding a key twice there hides the old value, and does not replace it.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-maps]: https://exercism.org/tracks/ocaml/concepts/maps
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
[ref-stdlib-hashtbl]: https://ocaml.org/manual/5.5/api/Hashtbl.html
