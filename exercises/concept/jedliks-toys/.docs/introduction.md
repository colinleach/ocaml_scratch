# Introduction

## Mutable Fields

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

### Changing a field

You make such a record, and read its fields, in the same way as for any other.
`<-` replaces the content of a mutable field:

```ocaml
let ada = { name = "Ada"; points = 0; lives = 3 }
```

```ocaml
ada.points <- 10;
ada.points
(* => 10 *)
```

There is no `!`, and `:=` does not work here: both are only for [references][concept-references].
`ada.points <- 10` has the type `unit`, so it can be followed by `;` and another expression.

### Functions that change a record

A function gets the record itself, not a copy, so everybody who has the record sees the change:

```ocaml
let win_points player points =
  player.points <- player.points + points;
  if player.points >= 100 then begin
    player.points <- player.points - 100;
    player.lives <- player.lives + 1
  end
```

```ocaml
win_points ada 95;
(ada.points, ada.lives)
(* => (5, 4) *)
```

Such functions usually return `unit`.

### Changing or copying?

`with` still makes a new record, and leaves the old one as it is:

```ocaml
let better_ada = { ada with points = 1000 }
```

```ocaml
(ada.points, better_ada.points) (* => (5, 1000) *)
```

If you only want to know what *would* happen, do not change the record: calculate the answer from its fields, or work with a copy.

[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
