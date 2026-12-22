# Introduction

## Functors

A *functor* is a function for modules: it takes a [module][concept-modules], and makes another one from it.

### Defining a functor

Printing a [list][concept-lists] works in the same way for every type, as soon as you know how to print one element.
This module type says what is needed:

```ocaml
module type Showable = sig
  type t

  val show : t -> string
end
```

The functor takes any such module, and calls it `S`:

```ocaml
module Make_printer (S : Showable) = struct
  let show_option option =
    match option with
    | None -> "nothing"
    | Some value -> S.show value

  let show_list list =
    "[" ^ String.concat ~sep:", " (List.map list ~f:S.show) ^ "]"
end
```

`String.concat` joins a list of strings, and puts `~sep` between them.

Inside, `S.t` can be any type.
All you know about it is what the module type says: there is a function `S.show` for it.

### Applying a functor

```ocaml
module Yes_no = struct
  type t = bool

  let show answer = if answer then "yes" else "no"
end

module Yes_no_printer = Make_printer (Yes_no)
```

`Yes_no` is written without `: Showable`, because that would hide that `t` is `bool`.
The compiler checks the module when the functor is applied.

`Yes_no_printer` is a module like any other:

```ocaml
Yes_no_printer.show_list [true; false; true] (* => "[yes, no, yes]" *)
Yes_no_printer.show_option None (* => "nothing" *)
```

You write the functions once, and get a printer for every type that you can show.

### The signature of a functor

The result of a functor can have a [module type][concept-module-types] too:

```ocaml
module type Printer = sig
  type element

  val show_list : element list -> string
end

module Make_list_printer (S : Showable) : Printer with type element = S.t = struct
  type element = S.t

  let show_list list = String.concat ~sep:" " (List.map list ~f:S.show)
end
```

`Printer` does not say what an `element` is.
`with type element = S.t` adds this: the elements have the type `t` of the module that the functor was given.
Without it, `element` would be an abstract type, and nobody could make a list to print.

A module type with such a *sharing constraint* also works for an ordinary module:

```ocaml
module Yes_no_list_printer : Printer with type element = bool =
  Make_list_printer (Yes_no)
```

```ocaml
Yes_no_list_printer.show_list [true; false] (* => "yes no" *)
```

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-module-types]: https://exercism.org/tracks/ocaml/concepts/module-types
[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
