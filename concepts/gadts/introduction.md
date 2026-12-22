# Introduction

*GADT* stands for "generalized algebraic data type".
It is a [variant][concept-variants] in which each constructor decides for itself what the [type parameter][concept-type-parameters] is:

```ocaml
type _ expr =
  | Number : int -> int expr
  | Truth : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | Less : int expr * int expr -> bool expr
```

The `_` says that `expr` has one parameter.
`Number 3` is an `int expr`, a calculation with an integer as its result, and `Less (Number 1, Number 2)` is a `bool expr`.
Something that makes no sense, such as `Add (Number 1, Truth true)`, is a type error.

A function can use this knowledge:

```ocaml
let rec eval : type a. a expr -> a = function
  | Number n -> n
  | Truth b -> b
  | Add (x, y) -> eval x + eval y
  | Less (x, y) -> eval x < eval y
```

```ocaml
eval (Add (Number 1, Number 2)) (* => 3 *)
eval (Less (Number 1, Number 2)) (* => true *)
```

The type of the result depends on the argument.
The annotation with `type a.` is necessary: it allows `a` to stand for another type in each case.

GADTs are an advanced tool.
They make some mistakes impossible, but need more annotations, and their error messages are hard to understand.
Ordinary [variants][concept-variants] are enough for most programs.

[concept-type-parameters]: https://exercism.org/tracks/ocaml/concepts/type-parameters
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
