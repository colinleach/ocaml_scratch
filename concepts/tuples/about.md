# About

A *tuple* is a fixed number of values, kept together in a fixed order.
The values can have different types:

```ocaml
let origin = (0, 0)
let country = ("Norway", 5_600_000, true)
```

It is the commas that make a tuple.
The parentheses are optional where the meaning is clear, but most programmers write them.

## Types

The type of a tuple gives the type of each part, with `*` between them:

| Tuple               | Type                    |
| ------------------- | ----------------------- |
| `(3, 4)`            | `int * int`             |
| `("Ada", 36)`       | `string * int`          |
| `("Ada", 36, true)` | `string * int * bool`   |
| `(1, (2, 3))`       | `int * (int * int)`     |

This `*` has nothing to do with multiplication.
It is read as "and": a `string * int` holds a string *and* an integer.

Tuples of different lengths have different types, and so does a tuple inside another.
A tuple cannot grow or shrink.

## Taking a tuple apart

A pattern of the same shape gives a name to each part.
It can be used in a `let`:

```ocaml
let (name, population, _) = country
```

```ocaml
name (* => "Norway" *)
population (* => 5600000 *)
```

`_` skips a part that is not needed.

The pattern can also take the place of a parameter:

```ocaml
let area (width, height) = width * height
```

```ocaml
area (3, 4) (* => 12 *)
```

This function has *one* parameter, a tuple, and its type is `int * int -> int`.
A function with two parameters has the type `int -> int -> int`, and is called as `area 3 4`.
The two are not interchangeable:

```text
Error: The function area has type Base.Int.t * Base.Int.t -> Base.Int.t
       It is applied to too many arguments
```

If you know languages where arguments go in parentheses with commas, this is an easy mistake to make.
OCaml functions normally have separate parameters, and take a tuple only when the values belong together.

For a tuple of two values, which is called a *pair*, there are two functions, [`fst` and `snd`][ref-base-fst]:

```ocaml
fst ("Ada", 36) (* => "Ada" *)
snd ("Ada", 36) (* => 36 *)
```

They work only on pairs.
There is no way to ask for "part number 3" of a tuple, so use a pattern.

Patterns can go as deep as the data:

```ocaml
let ((x1, y1), (x2, y2)) = ((1, 2), (3, 4))
```

```ocaml
x1 + y2 (* => 5 *)
```

## Returning several values

A function that has more than one result can return them in a tuple:

```ocaml
let divide a b = (a / b, a % b)
```

```ocaml
let (quotient, remainder) = divide 17 5
```

```ocaml
quotient (* => 3 *)
remainder (* => 2 *)
```

## Matching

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
describe_point (2, 2) (* => "on the diagonal" *)
```

A name can be used only once in a pattern, so `(x, x)` is an error.
The guard does the comparison instead.

### Matching several values at once

To match on two values together, make a tuple of them on the spot:

```ocaml
let traffic_rule light is_emergency =
  match light, is_emergency with
  | _, true -> "go"
  | "green", false -> "go"
  | _, false -> "stop"
```

```ocaml
traffic_rule "red" false (* => "stop" *)
```

Here most programmers leave out the parentheses.
This is much easier to read than one `match` inside another, and the compiler still checks that every combination has a case.

## Comparing

With `Base`, `=` does not work on tuples.
Compare the parts, each with the function for its type:

```ocaml
let same_person (name1, age1) (name2, age2) =
  String.equal name1 name2 && age1 = age2
```

```ocaml
same_person ("Ada", 36) ("Ada", 36) (* => true *)
```

## When to use a tuple

Tuples are best for two or three values that are used close to where they are made, such as a function's result.

The parts have no names, so with more of them it becomes hard to remember which is which, and nothing stops you from mixing up two parts of the same type.
A record, from the [Records concept][concept-records], gives each part a name.

For any number of values of the same type, use a list, from the [Lists concept][concept-lists].

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[ref-base-fst]: https://ocaml.org/p/base/latest/doc/base/Base/index.html#val-fst
