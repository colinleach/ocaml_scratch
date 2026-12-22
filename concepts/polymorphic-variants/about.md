# About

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

Like other constructors, they can hold values, as in `` `Rgb (255, 0, 0) ``.

## Their types

No definition is needed, because the compiler finds out the type from the way that the constructors are used.

- `` `Red `` has the type ``[> `Red ]``.
- `` [`Red; `Num 3] `` has the type ``[> `Num of int | `Red ] list``.
- The parameter of `warmth` has the type ``[< `Blue | `Red | `Yellow ]``.

The signs are easy to mix up:

- ``[> `Red ]`` is an *open* type, which means `` `Red `` *or more*.
  The value may be used where other constructors are possible too.
- ``[< `Blue | `Red | `Yellow ]`` is a *closed* type, which means these *or fewer*.
  The function can deal with these three, and with nothing else.
- ``[ `Blue | `Red ]``, without a sign, means exactly these.

So ``warmth `Green`` is a type error:

```text
The second variant type does not allow tag(s) `Green
```

A match with a case for everything else is open, and accepts any constructor:

```ocaml
let is_red color =
  match color with
  | `Red -> true
  | _ -> false
```

```ocaml
is_red `Green (* => false *)
```

## Naming and combining types

You can give such a type a name, and use it in another one:

```ocaml
type basic = [ `Red | `Yellow | `Blue ]
type color = [ basic | `Mixed of basic * basic ]
```

In a pattern, `#basic` stands for all the constructors of `basic`:

```ocaml
let rec describe (color : color) =
  match color with
  | `Red -> "red"
  | `Yellow -> "yellow"
  | `Blue -> "blue"
  | `Mixed (a, b) -> describe (a :> color) ^ " and " ^ describe (b :> color)

let is_mixed (color : color) =
  match color with
  | #basic -> false
  | `Mixed _ -> true
```

```ocaml
describe (`Mixed (`Red, `Blue)) (* => "red and blue" *)
is_mixed `Yellow (* => false *)
```

Every `basic` is a `color` too, but the compiler does not do the conversion by itself.
`(a :> color)` asks for it.
This is called a *coercion*, and is always safe: it costs nothing, and cannot fail.

## What they are good for

- Two types can share constructors, and one can extend another.
  With [ordinary variants][concept-variants], a constructor belongs to one type.
- Two libraries can use the same constructors, without depending on each other.
- For an argument with two or three choices, no type definition is needed.
  For example, `` `Ok `` and `` `Duplicate `` are results of a function in `Base`.
  `Hashtbl.add`, for a [hash table][concept-hash-tables], reports a key that is already there:

```ocaml
let table = Hashtbl.of_alist_exn (module String) [("a", 1)]
```

```ocaml
Hashtbl.add table ~key:"a" ~data:2 (* => `Duplicate *)
```

## Why ordinary variants are usually better

- *Typing mistakes*: if you write `` `Yelow `` in a value, this is simply another constructor.
  The compiler complains only when the value meets a function that does not know it, which may be far away.
  In a match with a `_` case, it never complains.
- *Messages*: the types are long, and so are the error messages.
- *Reading*: an ordinary type definition is one place that lists all the possibilities.

If you do use them, write the types in your signatures.
Then mistakes are found early.

So start with an ordinary variant, and use a polymorphic one when you need what only they can do.

[concept-hash-tables]: https://exercism.org/tracks/ocaml/concepts/hash-tables
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
