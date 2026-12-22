# About

A *module type* is a signature with a name.
It says what a module must contain, and any number of modules can satisfy it.

## Defining a module type

```ocaml
module type Shape = sig
  type t

  val name : string
  val area : t -> int
end
```

By convention, a signature that is meant for one kind of module often has the name `S`, as in `Comparable.S` in `Base`.

These two modules satisfy it:

```ocaml
module Square = struct
  type t = int

  let name = "square"
  let area side = side * side
end

module Rectangle = struct
  type t = { width : int; height : int }

  let name = "rectangle"
  let area { width; height } = width * height
  let is_wide { width; height } = width > height
end
```

Nothing in `Square` mentions `Shape`.
A module satisfies a module type if everything that the type asks for is there, with the right types.
It can contain more, such as `is_wide`.

## Checking a module

With `: Shape`, the compiler checks that the module satisfies the type:

```ocaml
module Hidden_square : Shape = Square
```

If something is missing, there is a message such as "The value `area` is required but not provided".

But this does more than check: it also hides everything that is not in `Shape`.
In `Shape`, `t` has no definition, so `Hidden_square.t` is an abstract type, as in the [Abstract Types concept][concept-abstract-types].
Nobody outside knows that it is an `int`, and there is no function to make one.
So `Hidden_square.area` cannot be used at all.

## Sharing constraints

`with type` adds a definition to a module type, which solves the problem:

```ocaml
module Open_square : Shape with type t = int = Square
```

```ocaml
Open_square.area 5 (* => 25 *)
```

Now it is known that `Open_square.t` is `int`.

With `:=` in place of `=`, the type disappears from the signature, and its definition is used everywhere.
So `Shape with type t := int` means:

```ocaml
module type Int_shape = sig
  val name : string
  val area : int -> int
end
```

## Building on another module type

`include` puts one signature into another:

```ocaml
module type Named_shape = sig
  include Shape

  val describe : t -> string
end
```

A module that satisfies `Named_shape` satisfies `Shape` too.

`include` with `:=` combines two signatures that both have a type `t`, which would not be allowed twice:

```ocaml
module type Printable = sig
  type t

  val to_string : t -> string
end

module type Printable_shape = sig
  include Shape
  include Printable with type t := t
end
```

## Modules as arguments

A function can take a module as an argument, and use what is inside:

```ocaml
module type Animal = sig
  val name : string
  val sound : string
end

module Cat = struct
  let name = "cat"
  let sound = "meow"
end

module Cow = struct
  let name = "cow"
  let sound = "moo"
end

let introduce (module A : Animal) = "The " ^ A.name ^ " says " ^ A.sound ^ "."
```

```ocaml
introduce (module Cat) (* => "The cat says meow." *)
introduce (module Cow) (* => "The cow says moo." *)
```

- `(module A : Animal)` as a parameter takes a module of the type `Animal`, and calls it `A`.
- `(module Cat)` as an argument turns the module into a value.
- The type of the function is `(module Animal) -> string`.

Such values are called *first-class modules*.
They can be stored like any other value, for example in a [list][concept-lists]:

```ocaml
let animals : (module Animal) list = [(module Cat); (module Cow)]
```

```ocaml
List.map animals ~f:introduce (* => ["The cat says meow."; "The cow says moo."] *)
```

The modules in the list can be quite different inside.
What they have in common is the module type.

The [Maps concept][concept-maps] has an example: `Map.empty (module String)`.

### Modules with a type

If the module contains a type that appears in the other arguments, the function has to say so.
`type a` gives this type a name.
`List.fold`, from the [Folds concept][concept-folds], adds up the areas:

```ocaml
let total_area (type a) (module S : Shape with type t = a) (shapes : a list) =
  List.fold shapes ~init:0 ~f:(fun total shape -> total + S.area shape)
```

```ocaml
total_area (module Square) [1; 2; 3] (* => 14 *)
total_area (module Rectangle) [{ width = 2; height = 3 }] (* => 6 *)
```

For a larger number of such functions, a [functor][concept-functors] is clearer.

## Module or record?

A [record][concept-records] of functions can do the same as a first-class module:

```ocaml
type animal = { name : string; sound : string }
```

It is simpler, and a good choice for a few functions.
Module types are better when there are types to go with the functions, when you use `include`, or when the modules exist anyway.

[concept-abstract-types]: https://exercism.org/tracks/ocaml/concepts/abstract-types
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-functors]: https://exercism.org/tracks/ocaml/concepts/functors
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-maps]: https://exercism.org/tracks/ocaml/concepts/maps
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
