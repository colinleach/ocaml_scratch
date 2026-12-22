# Introduction

## Tuples

A *tuple* is a fixed number of values, kept together in a fixed order.
The values can have different types:

```ocaml
let origin = (0, 0)
let country = ("Norway", 5_600_000, true)
```

The type of a tuple gives the type of each part, with `*` between them.
`origin` has the type `int * int`, and `country` has the type `string * int * bool`.
A tuple can be part of another tuple.

### Taking a tuple apart

A pattern of the same shape gives a name to each part, and `_` skips a part:

```ocaml
let (name, population, _) = country
```

```ocaml
name (* => "Norway" *)
```

If a part is a tuple itself, its pattern can be taken apart too:

```ocaml
let (city, (row, column)) = ("Oslo", (3, 7))
```

```ocaml
column (* => 7 *)
```

The pattern can also take the place of a parameter:

```ocaml
let area (width, height) = width * height
```

```ocaml
area (3, 4) (* => 12 *)
```

This function has *one* parameter, a tuple, and its type is `int * int -> int`.

For a tuple of two values, there are also the functions `fst` and `snd`:

```ocaml
fst ("Ada", 36) (* => "Ada" *)
snd ("Ada", 36) (* => 36 *)
```

### Returning several values

A function can return a tuple:

```ocaml
let divide a b = (a / b, a % b)
```

```ocaml
divide 17 5 (* => (3, 2) *)
```

### Matching

Tuple patterns work in `match` too, and each part can be any kind of pattern:

```ocaml
let describe_point point =
  match point with
  | (0, 0) -> "the origin"
  | (_, 0) -> "on the horizontal axis"
  | (0, _) -> "on the vertical axis"
  | (x, y) when x = y -> "on the diagonal"
  | _ -> "somewhere else"
```

```ocaml
describe_point (5, 0) (* => "on the horizontal axis" *)
```

To match two separate values together, write `match a, b with`, and a pattern for both in each case.

### Comparing

`=` works only on integers, not on tuples.
Compare the parts, each with the function for its type:

```ocaml
let same_person (name1, age1) (name2, age2) =
  String.equal name1 name2 && age1 = age2
```

```ocaml
same_person ("Ada", 36) ("Ada", 37) (* => false *)
```
