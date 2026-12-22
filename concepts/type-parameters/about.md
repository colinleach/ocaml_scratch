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

You know several types with a parameter: `int list` and `string option`.
The parameter comes before the name.
`list` alone is not a type, but `int list` is.

You can define your own.
The parameter goes before the name here too:

```ocaml
type 'a tagged = { tag : string; content : 'a }
```

```ocaml
let age = { tag = "age"; content = 42 }
let colors = { tag = "colors"; content = ["red"; "blue"] }
```

`age` has the type `int tagged`, and `colors` has the type `string list tagged`.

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
`Result.t`, from the [Results concept][concept-results], is another example: `(int, string) Result.t` has integers for success, and strings for errors.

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
let change_content item f = { tag = item.tag; content = f item.content }
```

```ocaml
(change_content colors List.length).content (* => 2 *)
```

The type is `'a tagged -> ('a -> 'b) -> 'b tagged`: the content can get another type.

A `with` can do this too, but only if it replaces *every* field that has the type `'a`.
Otherwise some fields would have the old type, and others the new one.

Functions in the standard modules follow the same pattern.
Compare `List.map`, `Option.map` and `Array.map`, which is for [arrays][concept-arrays]:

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

It can be used with the type `'a list -> 'a -> ('a -> 'a -> bool) -> int`.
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

`ref` makes a value that can change, as the [References concept][concept-references] explains.
The type of `log` is `'_weak1 list ref`.
It does not mean "any type", but "one type, which is not known yet".
The first use decides:

```ocaml
log := ["started"]
```

From now on, the type is `string list ref`.
If this were not so, you could put a string into the [list][concept-lists], and take it out as an integer.

You may also see a weak type when a function is the result of calling another one:

```ocaml
let same_list = Fn.compose List.rev List.rev
```

`Fn.compose` joins two functions into one, which calls both.

The type is `'_weak1 list -> '_weak1 list`.
Give the function a parameter of its own, and it is polymorphic again:

```ocaml
let same_list list = Fn.compose List.rev List.rev list
```

[concept-arrays]: https://exercism.org/tracks/ocaml/concepts/arrays
[concept-gadts]: https://exercism.org/tracks/ocaml/concepts/gadts
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-recursive-variants]: https://exercism.org/tracks/ocaml/concepts/recursive-variants
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
[concept-results]: https://exercism.org/tracks/ocaml/concepts/results
