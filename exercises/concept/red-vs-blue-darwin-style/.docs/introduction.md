# Introduction

## Modules

A *module* keeps types, values and functions together under one name.
You have used many of them: `String`, `List` and `Int` are modules.

### Defining a module

```ocaml
module Celsius = struct
  type t = { degrees : float }

  let freezing = { degrees = 0.0 }
  let make degrees = { degrees }
  let to_string temperature = Float.to_string temperature.degrees ^ " °C"
end
```

The name of a module starts with a capital letter, and everything between `struct` and `end` belongs to it.
Inside the module, use the names as they are.
From outside, write the name of the module and a dot first:

```ocaml
Celsius.to_string Celsius.freezing (* => "0. °C" *)
(Celsius.make 21.5).degrees (* => 21.5 *)
```

By convention, the main type of a module is called `t`, so here it is `Celsius.t`.

### Same names, different modules

Two modules can use the same names, and do not get in each other's way:

```ocaml
module Fahrenheit = struct
  type t = { degrees : float }

  let freezing = { degrees = 32.0 }
  let to_string temperature = Float.to_string temperature.degrees ^ " °F"
end
```

`Celsius.t` and `Fahrenheit.t` are different types, so you cannot mix them up by accident.

The fields of a [record][concept-records] belong to its module as well.
Outside of the module, the compiler may not find a field if it does not know the type yet.
There are two ways to help:

```ocaml
let is_warm (temperature : Celsius.t) = Float.(temperature.degrees > 20.0)
let is_cold temperature = Float.(temperature.Celsius.degrees < 5.0)
```

The first gives the type of the parameter, and the second puts the module before the field.

### Functions that take `()`

`()` is the only value of the type `unit`, and holds no information.
A function that needs no other argument takes this one, so that there is something to call it with:

```ocaml
module Greeting = struct
  let hello () = "Hello!"
end
```

```ocaml
Greeting.hello () (* => "Hello!" *)
```

The type of `hello` is `unit -> string`.

### Building on another module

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
`Celsius` stays as it is, and is still there to be used.

### Files and signatures

Every file is a module too: the file `lasagna.ml` makes the module `Lasagna`.
The `.mli` file is its *signature*, which lists what can be seen from outside.

A module in a `.mli` file is written with `sig` and `end`, and `val` in place of `let`:

```text
module Celsius : sig
  type t = { degrees : float }

  val freezing : t
  val make : float -> t
  val to_string : t -> string
end
```

A module can contain more than its signature mentions.
Anything else is a private helper, which cannot be used from other files.

[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
