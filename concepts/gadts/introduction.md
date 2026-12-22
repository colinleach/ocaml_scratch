# Introduction

*GADT* stands for "generalized algebraic data type".
It is a variant in which each constructor decides for itself what the type parameter is:

```ocaml
type _ expr =
  | Int : int -> int expr
  | Bool : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | Less : int expr * int expr -> bool expr
```

`Int 3` is an `int expr`, a calculation with an integer as its result, and `Less (Int 1, Int 2)` is a `bool expr`.
Something that makes no sense, such as `Add (Int 1, Bool true)`, is a type error.

A function can use this knowledge:

```ocaml
let rec eval : type a. a expr -> a = function
  | Int n -> n
  | Bool b -> b
  | Add (a, b) -> eval a + eval b
  | Less (a, b) -> eval a < eval b
```

```ocaml
eval (Add (Int 1, Int 2)) (* => 3 *)
eval (Less (Int 1, Int 2)) (* => true *)
```

The type of the result depends on the argument.
The annotation with `type a.` is necessary: it allows `a` to stand for another type in each case.

GADTs are an advanced tool.
They make some mistakes impossible, but need more annotations, and their error messages are hard to understand.
Ordinary variants are enough for most programs.
