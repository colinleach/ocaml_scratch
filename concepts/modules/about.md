# About

A *module* keeps types, values and functions together under one name.
You have used many of them: `String`, `List` and `Int` are modules.

## Defining a module

```ocaml
module Celsius = struct
  type t = { degrees : float }

  let freezing = { degrees = 0.0 }
  let make degrees = { degrees }
  let to_string temperature = Float.to_string temperature.degrees ^ " °C"
end
```

- The name of a module starts with a capital letter.
- Everything between `struct` and `end` belongs to the module.
- Inside the module, use the names as they are.
- From outside, write the name of the module and a dot first:

```ocaml
Celsius.to_string Celsius.freezing (* => "0. °C" *)
(Celsius.make 21.5).degrees (* => 21.5 *)
```

## Same names, different modules

Two modules can use the same names, and do not get in each other's way:

```ocaml
module Fahrenheit = struct
  type t = { degrees : float }

  let freezing = { degrees = 32.0 }
  let to_string temperature = Float.to_string temperature.degrees ^ " °F"
end
```

`Celsius.t` and `Fahrenheit.t` are different types, even though both are records with the same field.
The compiler does not accept one in place of the other, so you cannot mix them up by accident.

### Why `t`?

By convention, the main type of a module is called `t`.
So the type of temperatures is `Celsius.t`, which reads better than `Celsius.celsius`.
The modules of `Base` do the same: `String.t` is another name for `string`.

## Fields and constructors

The fields of a [record][concept-records] belong to its module as well.
If the compiler does not know the type yet, it does not find the field.
There are two ways to help:

```ocaml
let is_warm (temperature : Celsius.t) = Float.(temperature.degrees > 20.0)
let is_cold temperature = Float.(temperature.Celsius.degrees < 5.0)
```

The first gives the type of the parameter, and the second puts the module before the field.
For a constructor `C` of a [variant][concept-variants] in module `M`, write `M.C`.

## Opening a module

`open` makes all the names of a module available without a prefix.
You write `open Base` at the start of every file.

A *local open* does this for only one expression:

```ocaml
let average a b = Float.((a + b) / 2.0)

let summer () =
  let open Celsius in
  to_string (make 30.0)
```

```ocaml
average 1.0 4.0 (* => 2.5 *)
summer () (* => "30. °C" *)
```

Within `Float.( ... )`, the operators `+` and `/` are those of `Float`.

Use `open` for a whole file rarely.
With several of them, the reader cannot tell where a name comes from, and a later one can hide the names of an earlier one.

## A shorter name

A module can get a second name, which is called an *alias*:

```ocaml
module F = Fahrenheit
```

```ocaml
F.to_string F.freezing (* => "32. °F" *)
```

This is a good way to deal with long names, and clearer than `open`.

## Building on another module

`include` puts everything from one module into another:

```ocaml
module Better_celsius = struct
  include Celsius

  let boiling = make 100.0
  let to_string temperature = "exactly " ^ Celsius.to_string temperature
end
```

```ocaml
Better_celsius.to_string Better_celsius.boiling (* => "exactly 100. °C" *)
Better_celsius.to_string Better_celsius.freezing (* => "exactly 0. °C" *)
```

`Better_celsius` has all that `Celsius` has, a new value, and another version of `to_string`.
`Celsius` stays as it is.
The types are the same too, so a `Better_celsius.t` is a `Celsius.t`.

A later definition hides an earlier one with the same name.
But functions that came with `include` go on using the ones that they were written with: this is not inheritance, as in object-oriented languages.

The difference between the two words is this: `open` only makes names available, while `include` makes them a part of the new module.

## Modules in modules

A module can contain other modules, and the dots follow each other:

```ocaml
module Shop = struct
  module Item = struct
    type t = { name : string; price : int }
  end

  let total items = List.fold items ~init:0 ~f:(fun sum item -> sum + item.Item.price)
end
```

```ocaml
Shop.total [{ name = "tea"; price = 3 }; { name = "cup"; price = 8 }] (* => 11 *)
```

`List.fold`, from the [Folds concept][concept-folds], adds up the prices.

## Files are modules

Every file is a module too.
The file `lasagna.ml` makes the module `Lasagna`, with a capital letter, and other files use `Lasagna.preparation_time_in_minutes`.
This is why the tests of each exercise start with `open`, and the name of the exercise.

## Signatures

The `.mli` file is the *signature* of the module: it lists what can be seen from outside.
A module inside a file can have one as well:

```ocaml
module Banner : sig
  val greet : string -> string
end = struct
  let decorate text = "*** " ^ text ^ " ***"
  let greet name = decorate ("Hello, " ^ name)
end
```

```ocaml
Banner.greet "Ada" (* => "*** Hello, Ada ***" *)
```

`Banner.greet` can be used, and `Banner.decorate` cannot, since the signature does not mention it.
The signature stands between `sig` and `end`, and has `val` where the module has `let`.

The [Abstract Types concept][concept-abstract-types] shows what else you can hide, and the [Module Types concept][concept-module-types] how to give a signature a name.
[Objects][concept-objects] are another way to keep values and functions together, which is seldom used in OCaml.

[concept-abstract-types]: https://exercism.org/tracks/ocaml/concepts/abstract-types
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-module-types]: https://exercism.org/tracks/ocaml/concepts/module-types
[concept-objects]: https://exercism.org/tracks/ocaml/concepts/objects
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
