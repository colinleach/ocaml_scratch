# Introduction

## Module Types

A *module type* is a signature, as in the [Modules concept][concept-modules], with a name.
It says what a module must contain, and any number of modules can satisfy it.

### Defining a module type

```ocaml
module type Animal = sig
  val name : string
  val sound : string
  val lives_for : int -> string
end
```

These two modules satisfy it:

```ocaml
module Cat : Animal = struct
  let name = "cat"
  let sound = "meow"
  let lives_for years = "purrs for " ^ Int.to_string years ^ " years"
end

module Cow : Animal = struct
  let name = "cow"
  let sound = "moo"
  let lives_for years = "chews for " ^ Int.to_string years ^ " years"
end
```

With `: Animal`, the compiler checks that everything is there, with the right types.
It also hides anything else that the module contains.

A module without `: Animal` satisfies the type too, if it has everything that is needed.

Values such as `name` belong to a module just like functions:

```ocaml
Cat.name (* => "cat" *)
Cat.lives_for 15 (* => "purrs for 15 years" *)
```

### Modules as arguments

A function can take a module as an argument, and use what is inside:

```ocaml
let introduce (module A : Animal) = "The " ^ A.name ^ " says " ^ A.sound ^ "."
```

```ocaml
introduce (module Cat) (* => "The cat says meow." *)
introduce (module Cow) (* => "The cow says moo." *)
```

- `(module A : Animal)` as a parameter takes any module of the type `Animal`, and calls it `A` inside the function.
- `(module Cat)` as an argument turns the module into a value.
- The type of the function is `(module Animal) -> string`.

The function works for every animal, including those that somebody else defines later.

Such values can be stored in a [list][concept-lists], if you give the type:

```ocaml
let animals : (module Animal) list = [(module Cat); (module Cow)]
```

```ocaml
List.map animals ~f:introduce (* => ["The cat says meow."; "The cow says moo."] *)
List.map animals ~f:(fun animal -> introduce animal ^ " Hello!")
(* => ["The cat says meow. Hello!"; "The cow says moo. Hello!"] *)
```

`animal` is a value already, so it needs no `(module ...)`.

### Building on another module type

`include` puts one signature into another:

```ocaml
module type Pet = sig
  include Animal

  val food : string
end

module Dog : Pet = struct
  let name = "dog"
  let sound = "woof"
  let lives_for years = "barks for " ^ Int.to_string years ^ " years"
  let food = "bones"
end
```

`Dog` has everything that an `Animal` needs, so it can be used as one:

```ocaml
introduce (module Dog) (* => "The dog says woof." *)
```

This also works inside of a function that takes a `Pet`:

```ocaml
let feed (module P : Pet) = introduce (module P) ^ " Give it " ^ P.food ^ "!"
```

```ocaml
feed (module Dog) (* => "The dog says woof. Give it bones!" *)
```

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
