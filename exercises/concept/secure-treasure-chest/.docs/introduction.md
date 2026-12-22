# Introduction

## Abstract Types

An *abstract type* is a type whose definition is hidden.
Everybody can use its values, but only its own module knows what is inside.

### Hiding a definition

A [module][concept-modules] can have a signature, which lists what can be seen from outside.
If the signature has only `type t`, without `=` and a definition, the type is abstract.
Here the signature stands between the name of the module and the `=`:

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
Outside, `Percent.t` is a type of its own, and it is an error to use one as an `int`, or an `int` as a `Percent.t`.

```ocaml
Option.map (Percent.of_int 50) ~f:Percent.to_int (* => Some 50 *)
Option.map (Percent.of_int 120) ~f:Percent.to_int (* => None *)
```

For a whole file, the `.mli` file is the signature.
`type t` in the `.mli` file hides the definition, which is only in the `.ml` file.

### Rules that always hold

There is only one way to get a `Percent.t` from a number: `Percent.of_int`, which checks it.
So every `Percent.t` in the whole program is between 0 and 100, and no other function has to check this again.

Without an abstract type, anybody could write `120` where a percentage is expected.

### Choosing a definition

Since nobody outside can see the definition, it is your choice, and you can change it later.
`Percent.t` could be a [record][concept-records] as well, and no other part of the program would notice.

### Abstract types with parameters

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

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
