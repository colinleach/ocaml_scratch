# About

When a function has several parameters of the same type, it is easy to mix them up:

```ocaml
let ticket_price adults children = (12 * adults) + (5 * children)
```

In `ticket_price 3 1`, who is the 1?
A *label* gives an argument a name that the caller has to write, or at least may write:

```ocaml
let ticket_price ~adults ~children = (12 * adults) + (5 * children)
```

```ocaml
ticket_price ~adults:3 ~children:1 (* => 41 *)
```

## Calling

With labels, the order of the arguments does not matter:

```ocaml
ticket_price ~children:1 ~adults:3 (* => 41 *)
```

If a variable has the same name as the label, `~name` alone is enough.
This is called *punning*, as with the fields of a [record][concept-records]:

```ocaml
let adults = 2
let children = 3
```

```ocaml
ticket_price ~adults ~children (* => 39 *)
```

Anything longer than a name or a literal needs parentheses after the label, as in `~adults:(2 + 1)`.

A wrong label is an error:

```text
Error: The function applied to this argument has type
         adults:int -> children:int -> int
This argument cannot be applied with label ~kids
```

If you give all the arguments, OCaml also accepts them without labels, but the compiler warns about it, and the reader loses what the labels are for.

## Defining

`~adults` in a definition makes a parameter whose label and name are both `adults`.
They can be different, with the name inside the function after a colon:

```ocaml
let area ~width:w ~height:h = w * h
```

```ocaml
area ~width:3 ~height:4 (* => 12 *)
```

This is useful when the best label is a poor name inside the function.
Many labels are chosen so that a call reads well, such as `~from`, `~on` or `~by`.

After the colon there can be any pattern.
For a type annotation, put parentheses around everything, as in `~(width : int)`.

A function can have parameters with labels and without:

```ocaml
let repeat text ~times = String.concat (List.init times ~f:(fun _ -> text))
```

```ocaml
repeat "ha" ~times:3 (* => "hahaha" *)
```

An argument without a label is called a *positional* argument.

## Types

Labels are part of a function's type:

```text
val ticket_price : adults:int -> children:int -> int
val repeat : string -> times:int -> string
```

In a type, there is no `~`.
When a function is described in an `.mli` file, the labels in the `.ml` file have to be the same, and in the same order.

## Partial application

A function can get only some of its arguments, as the [Currying concept][concept-currying] explains.
Labelled arguments can be filled in in any order, and the others stay open:

```ocaml
let price_for_couple = ticket_price ~adults:2
let price_with_baby = ticket_price ~children:0
```

```ocaml
price_for_couple ~children:3 (* => 39 *)
price_with_baby ~adults:1 (* => 12 *)
```

This is why functions with labels work so well with `|>`, from the [Pipelines concept][concept-pipelines].

## Functions with labels as arguments

A parameter that is a function can have a label too.
The functions of `Base` use `~f` for it, so that the function can come last, however long it is.
`List.fold`, from the [Folds concept][concept-folds], has such a label:

```ocaml
let sum_of numbers ~f = List.fold numbers ~init:0 ~f:(fun total n -> total + f n)
```

```ocaml
sum_of [1; 2; 3] ~f:(fun n -> n * n) (* => 14 *)
```

The function that is passed can have labels itself.
Then its type must have the same labels, in the same order:

```ocaml
let price_of_group price = price ~adults:2 ~children:2
```

```ocaml
price_of_group ticket_price (* => 34 *)
price_of_group (fun ~adults ~children -> adults + children) (* => 4 *)
```

## When to use labels

The convention in `Base` is a good one to follow:

- The value that the function works on comes first, without a label.
- A function argument is called `~f`.
- Other arguments get a label, unless their meaning is obvious, as in `Int.max 3 4`.

Labels help most when two arguments have the same type, and for a `bool`: `render ~bold:true` says more than `render true`.

An argument that the caller may leave out is an *optional argument*.
See the [Optional Arguments concept][concept-optional-arguments].

[concept-currying]: https://exercism.org/tracks/ocaml/concepts/currying
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-optional-arguments]: https://exercism.org/tracks/ocaml/concepts/optional-arguments
[concept-pipelines]: https://exercism.org/tracks/ocaml/concepts/pipelines
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
