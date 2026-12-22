# About

The fields of a [record][concept-records] cannot be changed, unless the type says so.
The word `mutable` before a field allows it:

```ocaml
type player = {
  name : string;
  mutable points : int;
  mutable lives : int;
}
```

`points` and `lives` can change, and `name` cannot.

## Changing a field

`<-` replaces the content of a mutable field:

```ocaml
let ada = { name = "Ada"; points = 0; lives = 3 }
```

```ocaml
ada.points <- 10;
ada.points
(* => 10 *)
```

- To make the record and to read its fields, you do the same as for any other record.
  There is no `!`, as there is for a [reference][concept-references].
- `ada.points <- 10` has the type `unit`, so it can be followed by `;` and another expression.
- `ada` is still the same record, with a different content.

Trying to change `name` is an error:

```text
Error: The record field name is not mutable
```

Do not mix up the three signs: `=` gives a field its first value, `<-` replaces it, and `:=` is for references.

## Functions that change a record

A function gets the record itself, not a copy, so everybody who has the record sees the change:

```ocaml
let lose_life player =
  if player.lives > 0 then player.lives <- player.lives - 1

let win_points player points =
  player.points <- player.points + points;
  if player.points >= 100 then begin
    player.points <- player.points - 100;
    player.lives <- player.lives + 1
  end
```

```ocaml
win_points ada 95;
lose_life ada;
(ada.points, ada.lives)
(* => (5, 3) *)
```

Such functions usually return `unit`.
This tells the reader that they are called for what they change.

## Changing or copying?

There are two ways to get a player with more points:

```ocaml
let add_in_place player points = player.points <- player.points + points

let with_more_points player points =
  { player with points = player.points + points }
```

The first changes the record, and returns `()`.
The second leaves it as it is, and returns a new one:

```ocaml
let better_ada = with_more_points ada 1000
```

```ocaml
(ada.points, better_ada.points) (* => (5, 1005) *)
```

`with` works for records with mutable fields too.
The copy has fields of its own, so a later change to one of the two does not affect the other.

A second name does not make a copy:

```ocaml
let same = ada
```

```ocaml
same.lives <- 9;
ada.lives
(* => 9 *)
```

## When to use mutable fields

Prefer records that do not change, and `with`.
You can then pass a record to any function, and be sure that it is the same afterwards.

Mutable fields are a good choice:

- for something that has an identity, and changes over time, such as a player in a game, or a connection to a server;
- when many parts of a program must see the same current state;
- in the inside of a data structure, where making copies would be too slow.

Mark only the fields as `mutable` that really have to change.

A record that changes should not be used as a key in a [map][concept-maps] or a [hash table][concept-hash-tables], since it would not be found again after a change.

## References are records

There is nothing special about a reference.
It is a record with one mutable field, called `contents`:

```text
type 'a ref = { mutable contents : 'a }
```

`'a` stands for the type of the content.

`!r` means `r.contents`, and `r := x` means `r.contents <- x`.

```ocaml
let count = ref 5
```

```ocaml
count.contents (* => 5 *)
```

A single value that changes is usually a reference, and several that belong together are a record with mutable fields.

OCaml also has [objects][concept-objects], which keep such fields together with the functions for them, but they are seldom used.

[concept-hash-tables]: https://exercism.org/tracks/ocaml/concepts/hash-tables
[concept-maps]: https://exercism.org/tracks/ocaml/concepts/maps
[concept-objects]: https://exercism.org/tracks/ocaml/concepts/objects
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
