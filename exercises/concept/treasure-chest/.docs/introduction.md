# Introduction

## Type Parameters

Some functions work for values of any type, and some types can hold values of any type.
Both use *type parameters*.

### Type variables

A name with an apostrophe in a type, such as `'a`, is a *type variable*, and stands for any type:

```ocaml
let pair_up x = (x, x)
let swap (x, y) = (y, x)
```

The type of `pair_up` is `'a -> 'a * 'a`, and the type of `swap` is `'a * 'b -> 'b * 'a`.

```ocaml
pair_up 3 (* => (3, 3) *)
pair_up "hi" (* => ("hi", "hi") *)
swap (1, "one") (* => ("one", 1) *)
```

The same variable always stands for the same type within one use of the function.
Different variables can stand for different types.

You do not have to ask for this.
The compiler finds the most general type by itself: as long as a function does nothing special with a value, any type will do.
As soon as you calculate with a value, or compare it, its type is fixed.

### Types with a parameter

You know some types with a parameter: `int list` and `string option`.
You can define your own, with the parameter before the name:

```ocaml
type 'a tagged = { tag : string; content : 'a }
```

```ocaml
let age = { tag = "age"; content = 42 }
let colors = { tag = "colors"; content = ["red"; "blue"] }
```

`age` has the type `int tagged`, and `colors` has the type `string list tagged`.

[Variants][concept-variants] can have parameters too, and there can be more than one:

```ocaml
type 'a answer = Unknown | Known of 'a
type ('a, 'b) choice = First_one of 'a | Second_one of 'b
```

`Known 42` has the type `int answer`, and `[First_one 1; Second_one "two"]` has the type `(int, string) choice list`.

### Functions for your own types

```ocaml
let map_answer answer f =
  match answer with
  | Unknown -> Unknown
  | Known value -> Known (f value)
```

```ocaml
map_answer (Known "yes") String.length (* => Known 3 *)
```

The type of `map_answer` is `'a answer -> ('a -> 'b) -> 'b answer`.
It takes a function from any type to any other, so the value can get another type.
Here, a `string answer` became an `int answer`.

### Promises in the `.mli` file

If an interface file says that a function works for any type, it has to.
This function takes only lists of integers, because of the `0`:

```ocaml
let first_or_zero list =
  match list with
  | [] -> 0
  | first :: _ -> first
```

With `val first_or_zero : 'a list -> 'a` in the `.mli` file, it does not compile, and the message says "Values do not match".
Then look for the place that fixes the type.

[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
