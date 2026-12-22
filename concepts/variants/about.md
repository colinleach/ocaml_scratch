# About

A *variant* is a type whose values you list yourself:

```ocaml
type direction = North | East | South | West
```

`direction` is a new type, with exactly four values.
Each name in the list is a *constructor*.
Constructors start with a capital letter, and types with a small one.

```ocaml
let heading = East
```

`heading` has the type `direction`.
It is not a string or a number, and the compiler does not let you mix them up.
A misspelled name is an error too, unlike a misspelled string:

```text
Error: Unbound constructor Est
Hint:         Did you mean East?
```

In other languages, types like this one are called *enumerations*.
You have used a variant already: `bool` is one, whose constructors are `true` and `false`, the only ones that start with a small letter.

## Constructors with data

What makes variants more powerful than most enumerations is that a constructor can hold data.
Its type comes after `of`:

```ocaml
type shape =
  | Circle of float
  | Rectangle of float * float
  | Point
```

A `Circle` holds one `float`, a `Rectangle` holds two, and a `Point` holds nothing.
When the constructors are listed on several lines, the first `|` is usual.

To make a value, write the data after the constructor.
Two or more pieces of data go in parentheses:

```ocaml
let small = Circle 1.5
let door = Rectangle (2., 0.5)
let dot = Point
```

`Circle 1.5` looks like a function call, but a constructor is not a function, and cannot be used without its data:

```text
Error: The constructor Circle expects 1 argument(s),
       but is applied here to 0 argument(s)
```

A `shape` is always one of the three, and it remembers which.
Such a type is also called a *sum type* or a [*tagged union*][wiki-tagged-union].
Together with [tuples][concept-tuples] and [records][concept-records], variants are known as *algebraic data types*.

An option, from the [Options concept][concept-options], holds a value or nothing.
It is a variant too, defined in the same way:

```text
type 'a option = None | Some of 'a
```

The [Type Parameters concept][concept-type-parameters] explains the `'a`.

## Matching

`match` finds out which constructor a value has, and names its data:

```ocaml
let area shape =
  match shape with
  | Circle radius -> Float.pi *. radius *. radius
  | Rectangle (width, height) -> width *. height
  | Point -> 0.
```

```ocaml
area (Rectangle (2., 3.)) (* => 6. *)
area Point (* => 0. *)
```

The pattern for the data can be of any kind.
Here one constructor is inside another:

```ocaml
type vehicle =
  | Car of direction
  | Parked

let is_heading_north vehicle =
  match vehicle with
  | Car North -> true
  | Car _ | Parked -> false
```

```ocaml
is_heading_north (Car North) (* => true *)
is_heading_north (Car West) (* => false *)
```

`_` after a constructor skips its data.

## The compiler finds missing cases

If a `match` leaves out a constructor, the compiler warns you, and names an example:

```text
Warning 8 [partial-match]: this pattern-matching is not exhaustive.
  Here is an example of a case that is not matched: Rectangle (_, _)
```

This is most helpful when a type changes.
Add a constructor `Triangle`, and the compiler points to every `match` that has to deal with it.

A case with `_` for all the rest turns this help off, since it covers `Triangle` too, perhaps wrongly.
So list the constructors when there are only a few of them.

## Making wrong values impossible

A variant can often say exactly what is allowed.
Suppose that an order is waiting, sent with a tracking number, or cancelled for a reason.
With strings and [options][concept-options], it would be possible to have an order that is waiting, but has a tracking number.
With this type, it is not:

```ocaml
type order =
  | Waiting
  | Sent of int
  | Cancelled of string
```

OCaml programmers call this "making illegal states unrepresentable".

## Comparing

With `Base`, `=` works only on integers, so `North = North` is a type error.
Use a `match` instead.
This is usually what you want in any case, since it can look at the data as well.

If a type needs a function for equality, write one:

```ocaml
let equal_direction a b =
  match a, b with
  | North, North | East, East | South, South | West, West -> true
  | (North | East | South | West), _ -> false
```

`match a, b with` looks at two values at once, as the [Tuples concept][concept-tuples] describes.
In larger programs, a tool called [`ppx_deriving`][web-ppx-deriving], or `Base`'s own version of it, writes such functions.

## Two types with the same constructor

If two types in a file have a constructor with the same name, OCaml takes the last one defined, unless it knows which type to expect.
A type annotation settles it, as in `(heading : direction)`.

[Polymorphic variants][concept-polymorphic-variants] are a kind of variant whose constructors belong to no type, so that several types can share them.

## Printing

OCaml cannot print a value of your own type by itself.
Write a function that turns it into a string:

```ocaml
let direction_name = function
  | North -> "north"
  | East -> "east"
  | South -> "south"
  | West -> "west"
```

```ocaml
direction_name heading (* => "east" *)
```

[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-polymorphic-variants]: https://exercism.org/tracks/ocaml/concepts/polymorphic-variants
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[concept-type-parameters]: https://exercism.org/tracks/ocaml/concepts/type-parameters
[web-ppx-deriving]: https://github.com/ocaml-ppx/ppx_deriving
[wiki-tagged-union]: https://en.wikipedia.org/wiki/Tagged_union
