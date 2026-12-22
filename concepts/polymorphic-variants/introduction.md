# Introduction

A *polymorphic variant* is a constructor that belongs to no type definition.
It is written with a backtick, and can be used at once:

```ocaml
let warmth color =
  match color with
  | `Red -> 3
  | `Yellow -> 2
  | `Blue -> 0
```

```ocaml
warmth `Red (* => 3 *)
```

The compiler finds out the types by itself:

- The type of `` `Red `` is ``[> `Red ]``, which means `` `Red `` *or more*.
- The type of the parameter of `warmth` is ``[< `Blue | `Red | `Yellow ]``, which means these *or fewer*.

A value may be used where other constructors are allowed too, so its type is open.
A function can deal only with the constructors that it has a case for.

So ``warmth `Green`` is a type error.

You can give such types a name, and build one on another:

```ocaml
type basic = [ `Red | `Yellow | `Blue ]
type color = [ basic | `Mixed of basic * basic ]
```

This is something that [ordinary variants][concept-variants] cannot do, since each of their constructors belongs to one type.
But ordinary variants are the better choice most of the time.
Their definition lists all the possibilities in one place, and the compiler finds a mistyped constructor at once.
A mistyped `` `Yelow `` is simply a new constructor, until it meets a function that does not know it.

[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
