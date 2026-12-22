# About

An *abstract type* is a type whose definition is hidden.
Everybody can use its values, but only its own module knows what is inside.

## Hiding a definition

A [module][concept-modules] can have a signature, which lists what can be seen from outside.
If the signature has only `type t`, without `=` and a definition, the type is abstract:

```ocaml
module Percent : sig
  type t

  val of_int : int -> t option
  val to_int : t -> int
  val add : t -> t -> t
end = struct
  type t = int

  let of_int n = if n >= 0 && n <= 100 then Some n else None
  let to_int percent = percent
  let add a b = Int.min 100 (a + b)
end
```

Inside the module, `t` is `int`, and the functions can calculate with it.
Outside, `Percent.t` is a type of its own.
It is an error to use one as an `int`, or an `int` as a `Percent.t`.

```ocaml
Option.map (Percent.of_int 50) ~f:Percent.to_int (* => Some 50 *)
Option.map (Percent.of_int 120) ~f:Percent.to_int (* => None *)
```

For a whole file, the `.mli` is the signature, and `type t` there hides the definition in the `.ml`.

## Rules that always hold

There is only one way to get a `Percent.t` from a number: `Percent.of_int`, which checks it.
So every `Percent.t` in the whole program is between 0 and 100, and no other function has to check this again.
Such a rule is called an *invariant*.

It is enough to look at the module to be sure of it:

- every function that makes a value must follow the rule, as `of_int` and `add` do;
- every other function can rely on it.

Without an abstract type, anybody could write `120` where a percentage is expected.

A function like `of_int` turns an unchecked value into a checked one, and the type remembers that this was done.
People call this "parse, do not validate".

## What is hidden, and what is not

The signature decides for each part of a module:

| In the signature        | From outside                                        |
| ----------------------- | --------------------------------------------------- |
| `type t`                | the type can be named, but not looked into          |
| `type t = { a : int }`  | the type can be made, read and matched by everybody |
| `val f : t -> int`      | the function can be used                            |
| nothing                 | the type or function cannot be seen at all          |

With an abstract type, everything goes through the functions in the signature.
So think about what users need: a way to make a value, ways to use it, and often a way to show it.
The toplevel can only print `<abstr>` for such a value.

Base does the same: you cannot look into a map or a set, whose types are abstract.

## Changing your mind

Nobody outside can depend on something that they cannot see.
So you can replace the definition later:

```ocaml
module type Temperature = sig
  type t

  val of_celsius : float -> t
  val to_celsius : t -> float
end

module In_celsius : Temperature = struct
  type t = float

  let of_celsius degrees = degrees
  let to_celsius temperature = temperature
end

module In_kelvin : Temperature = struct
  type t = { kelvin : float }

  let of_celsius degrees = { kelvin = degrees +. 273.15 }
  let to_celsius temperature = temperature.kelvin -. 273.15
end
```

```ocaml
In_celsius.to_celsius (In_celsius.of_celsius 20.0) (* => 20. *)
In_kelvin.to_celsius (In_kelvin.of_celsius 20.0) (* => 20. *)
```

A program that uses one of these modules works with the other too, without any change.
`module type` gives the signature a name, so that it can be used twice, as the [Module Types concept][concept-module-types] explains.

## Abstract types with parameters

An abstract type can have parameters, and the signature shows them:

```ocaml
module Basket : sig
  type 'a t

  val empty : 'a t
  val put : 'a t -> 'a -> 'a t
  val count : 'a t -> int
end = struct
  type 'a t = 'a list

  let empty = []
  let put basket thing = thing :: basket
  let count = List.length
end
```

```ocaml
Basket.count (Basket.put (Basket.put Basket.empty "apple") "pear") (* => 2 *)
```

Users see that a `string Basket.t` holds strings, but not that it is a [list][concept-lists].

## Private types

`private` is a compromise: everybody can look into a value, but only the module can make one:

```ocaml
module Even : sig
  type t = private int

  val of_int : int -> t option
end = struct
  type t = int

  let of_int n = if n % 2 = 0 then Some n else None
end
```

`(x :> int)` turns an `Even.t` into an `int`, and there is no way back other than `Even.of_int`.
With a private record or variant, pattern matching works outside of the module, and making a value does not.

## Phantom types

A type parameter does not have to appear in the definition at all.
Then it is called a *phantom* parameter, and serves as a label for the compiler:

```ocaml
type meters
type miles

module Distance : sig
  type 'unit t

  val meters : float -> meters t
  val miles : float -> miles t
  val add : 'unit t -> 'unit t -> 'unit t
  val to_float : 'unit t -> float
end = struct
  type 'unit t = float

  let meters x = x
  let miles x = x
  let add a b = a +. b
  let to_float x = x
end
```

```ocaml
Distance.to_float (Distance.add (Distance.meters 2.5) (Distance.meters 1.0)) (* => 3.5 *)
```

Adding meters to miles is a type error, although both are just floats inside.
This costs nothing when the program runs.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-module-types]: https://exercism.org/tracks/ocaml/concepts/module-types
[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
