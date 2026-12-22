# About

A *functor* is a function for modules: it takes a module, and makes another one from it.

## Defining a functor

Printing a [list][concept-lists] works in the same way for every type, as soon as you know how to print one element.
This [module type][concept-module-types] says what is needed:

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

Inside, `S.t` is a type about which nothing is known, except that there is a function `S.show` for it.

## Applying a functor

```ocaml
module Yes_no = struct
  type t = bool

  let show answer = if answer then "yes" else "no"
end

module Yes_no_printer = Make_printer (Yes_no)
```

`Yes_no_printer` is a module like any other:

```ocaml
Yes_no_printer.show_list [true; false; true] (* => "[yes, no, yes]" *)
Yes_no_printer.show_option None (* => "nothing" *)
```

The argument can be written in place, too:

```ocaml
module Int_printer = Make_printer (struct
  type t = int

  let show = Int.to_string
end)
```

```ocaml
Int_printer.show_list [1; 2] (* => "[1, 2]" *)
```

By convention, a functor is often called `Make`, inside a module that says what it makes, such as `Hashtbl.Make` in the standard library.

## The signature of a functor

The result of a functor can have a module type:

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

The *sharing constraint* `with type element = S.t` matters.
Without it, `element` would be an [abstract type][concept-abstract-types].
Nobody could know that the printer made from `Yes_no` prints `bool` values, so nobody could use it.

In an `.mli` file, a functor is written in this way:

```text
module Make_list_printer (S : Showable) : Printer with type element = S.t
```

## More than one parameter

A functor can take several modules, one after the other:

```ocaml
module Make_pair_printer (A : Showable) (B : Showable) = struct
  type t = A.t * B.t

  let show (a, b) = A.show a ^ " and " ^ B.show b
end

module Two_answers = Make_pair_printer (Yes_no) (Yes_no)
```

```ocaml
Two_answers.show (true, false) (* => "yes and no" *)
```

The result has a type `t` and a function `show`, so it is `Showable` itself.
So functors can be combined: `Make_printer (Two_answers)` prints lists of pairs.

## Functors in `Base`

`Comparable.Make` takes a module with a type `t`, and the functions `compare` and `sexp_of_t`.
It makes all the operators, and functions such as `max` and `between`:

```ocaml
module Version = struct
  module T = struct
    type t = { major : int; minor : int }

    let compare a b =
      match Int.compare a.major b.major with
      | 0 -> Int.compare a.minor b.minor
      | order -> order

    let sexp_of_t version = List.sexp_of_t Int.sexp_of_t [version.major; version.minor]
  end

  include T
  include Comparable.Make (T)
end
```

```ocaml
Version.( < ) { major = 5; minor = 4 } { major = 5; minor = 10 } (* => true *)
(Version.max { major = 4; minor = 14 } { major = 5; minor = 0 }).major (* => 5 *)
```

`sexp_of_t` turns a value into a form that can be printed, which `Base` uses for messages.

This pattern is common: an inner module `T` has the basic things, and `include` puts them together with what the functor makes from them.

`Comparator.Make` makes only what a [map][concept-maps] or a [set][concept-sets] needs.
`Comparable.Make` includes that, so `Map.empty (module Version)` works.

## Functor or first-class module?

`Base` could have had a functor for maps, and the standard library does: `Map.Make (String)` makes a module for maps with strings as keys.
In `Base`, you pass `(module String)` to the function that makes a map, which is a *first-class module*.

- A functor is applied once for each type, and makes a whole module of functions.
  It is a good choice when there are many functions, or new types.
- A function with a first-class module is lighter, and suits a single function.
  The choice of the module can even depend on something that is known only when the program runs.

## Compared with type classes

In languages such as Haskell, *type classes* do a similar job, and so do traits in Rust.
There, the compiler finds the right instance by itself, and in OCaml, you name the module.
This is more to write, but it is always clear which module is used, and there can be several for one type.

## When to use a functor

Do not start with one.
If a function needs to know only one or two things about a type, pass functions as arguments, as `List.sort` does with `~compare`.
A functor is worth it when the same few things would have to be passed to many functions.

[concept-abstract-types]: https://exercism.org/tracks/ocaml/concepts/abstract-types
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-maps]: https://exercism.org/tracks/ocaml/concepts/maps
[concept-module-types]: https://exercism.org/tracks/ocaml/concepts/module-types
[concept-sets]: https://exercism.org/tracks/ocaml/concepts/sets
