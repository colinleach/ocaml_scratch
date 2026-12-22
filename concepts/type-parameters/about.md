# About

Some functions work for values of any type.
Some types can hold values of any type.
Both use *type parameters*.

## Type variables

A name with an apostrophe in a type, such as `'a`, is a *type variable*, and stands for any type.
It is often read as "alpha", and `'b` as "beta".

```ocaml
let pair_up x = (x, x)
let swap (x, y) = (y, x)
```

| Function  | Type                 |
| --------- | -------------------- |
| `pair_up` | `'a -> 'a * 'a`      |
| `swap`    | `'a * 'b -> 'b * 'a` |

```ocaml
pair_up 3 (* => (3, 3) *)
pair_up "hi" (* => ("hi", "hi") *)
swap (1, "one") (* => ("one", 1) *)
```

- The same variable always stands for the same type within one use of the function.
  So both elements of the result of `pair_up` have the type of its argument.
- Different variables *can* stand for different types, but do not have to.

Such functions are called *polymorphic*.

You do not have to ask for this.
The compiler finds the most general type by itself: as long as a function does nothing special with a value, any type will do.
As soon as you calculate with `x`, or compare it, its type is fixed:

```ocaml
let twice x = x + x (* int -> int *)
```

The type of a function can tell you a lot.
A function of type `'a list -> 'a option` knows nothing about the elements, so what it returns can only be one of them, or `None`.

## Types with a parameter

You know several types with a parameter: `int list`, `string option` and `float array`.
The parameter comes before the name.
`list` alone is not a type, but `int list` is.

You can define your own.
The parameter goes before the name here too:

```ocaml
type 'a labelled = { label : string; content : 'a }
```

```ocaml
let age = { label = "age"; content = 42 }
let colors = { label = "colors"; content = ["red"; "blue"] }
```

`age` has the type `int labelled`, and `colors` has the type `string list labelled`.

Variants can have parameters too.
This is how `option` is defined:

```text
type 'a option = None | Some of 'a
```

For more than one parameter, use parentheses and commas:

```ocaml
type ('a, 'b) choice = First_one of 'a | Second_one of 'b | Both of 'a * 'b
```

```ocaml
let choices = [First_one 1; Second_one "two"; Both (3, "three")]
```

`choices` has the type `(int, string) choice list`.
`Result.t` is another example: `(int, string) Result.t` has integers for success, and strings for errors.

A type with a parameter can refer to itself, as in the [Recursive Variants concept][concept-recursive-variants]:

```ocaml
type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree

let rec size tree =
  match tree with
  | Leaf -> 0
  | Node (left, _, right) -> size left + 1 + size right
```

```ocaml
size (Node (Leaf, "root", Node (Leaf, "branch", Leaf))) (* => 2 *)
```

## Functions for your own types

```ocaml
let change_content labelled f =
  { label = labelled.label; content = f labelled.content }
```

```ocaml
(change_content colors List.length).content (* => 2 *)
```

The type is `'a labelled -> ('a -> 'b) -> 'b labelled`: the content can get another type.

A `with` can do this too, but only if it replaces *every* field that has the type `'a`.
Otherwise some fields would have the old type, and others the new one.

Functions in the standard modules follow the same pattern.
Compare `List.map`, `Option.map` and `Array.map`:

```text
'a list -> f:('a -> 'b) -> 'b list
'a option -> f:('a -> 'b) -> 'b option
'a array -> f:('a -> 'b) -> 'b array
```

## Comparing values of any type

With `Base`, `=` works only for `int`.
So a function for any type cannot compare its values, unless it is told how.
It takes the comparison as an argument:

```ocaml
let count_equal list wanted equal =
  List.count list ~f:(fun element -> equal element wanted)
```

```ocaml
count_equal ["a"; "b"; "a"] "a" String.equal (* => 2 *)
```

Its type is `'a list -> 'a -> ('a -> 'a -> bool) -> int`.
Many functions of `Base` do the same, such as `List.mem`, with its argument `~equal`.

## Writing types yourself

A type variable in an annotation does not *demand* that a function works for any type:

```ocaml
let add_one (x : 'a) = x + 1
```

This compiles, and `add_one` has the type `int -> int`.
In an annotation, `'a` means "some type, which the compiler may find out".

In an interface file, it is a promise.
If the `.mli` says `val first : 'a list -> 'a option`, a function that works only for lists of integers is an error: "Values do not match".

To demand it in the `.ml`, write `'a.` before the type:

```ocaml
let first : 'a. 'a list -> 'a option = fun list -> List.hd list
```

There is also `type a.`, in which `a` is written without an apostrophe.
You need it for some advanced types, such as those in the [GADTs concept][concept-gadts].

## Weak type variables

Sometimes the compiler shows a strange type variable:

```ocaml
let log = ref []
```

The type of `log` is `'_weak1 list ref`.
It does not mean "any type", but "one type, which is not known yet".
The first use decides:

```ocaml
log := ["started"]
```

From now on, the type is `string list ref`.
If this were not so, you could put a string into the list, and take it out as an integer.

You may also see a weak type when a function is the result of calling another one:

```ocaml
let same_list = Fn.compose List.rev List.rev
```

The type is `'_weak1 list -> '_weak1 list`.
Give the function a parameter of its own, and it is polymorphic again:

```ocaml
let same_list list = Fn.compose List.rev List.rev list
```

[concept-gadts]: https://exercism.org/tracks/ocaml/concepts/gadts
[concept-recursive-variants]: https://exercism.org/tracks/ocaml/concepts/recursive-variants
