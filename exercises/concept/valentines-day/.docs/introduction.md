# Introduction

## Variants

A *variant* is a type whose values you list yourself:

```ocaml
type direction = North | East | South | West
```

`direction` is a new type, with exactly four values.
Each name in the list is a *constructor*, and starts with a capital letter.

```ocaml
let heading = East
```

A misspelled constructor is a compile error, unlike a misspelled string.

### Constructors with data

A constructor can hold data, whose type comes after `of`:

```ocaml
type shape =
  | Circle of float
  | Rectangle of float * float
  | Point
```

A `Circle` holds one `float`, a `Rectangle` holds two, and a `Point` holds nothing.

To make a value, write the data after the constructor, with parentheses around two or more pieces of data:

```ocaml
let small = Circle 1.5
let door = Rectangle (2., 0.5)
let dot = Point
```

### Matching

`match` finds out which constructor a value has, and names its data:

```ocaml
let area shape =
  match shape with
  | Circle radius -> Float.pi *. radius *. radius
  | Rectangle (width, height) -> width *. height
  | Point -> 0.
```

```ocaml
area door (* => 1. *)
area (Rectangle (2., 3.)) (* => 6. *)
```

A value such as `Rectangle (2., 3.)` needs parentheses around it when it is an argument.

One pattern can go inside another, `_` skips the data, and guards work as usual:

```ocaml
type vehicle =
  | Car of direction
  | Bus of int
  | Parked

let describe vehicle =
  match vehicle with
  | Car North -> "a car going north"
  | Car _ -> "some other car"
  | Bus number when number > 100 -> "a night bus"
  | Bus _ -> "a bus"
  | Parked -> "a parked vehicle"
```

```ocaml
describe (Car West) (* => "some other car" *)
describe (Bus 142) (* => "a night bus" *)
```

If you leave out a constructor, the compiler warns you that the `match` is not exhaustive, and names one that is missing.
A last case with `_` for everything else would turn off this help, so list the constructors when there are only a few.

`=` works only on integers.
To find out which constructor a value has, use `match`.

### Types in the exercise files

A type that the tests use has to be in both files, the `.ml` and the `.mli`, and they must be the same.
In this exercise, the types are written for you.
