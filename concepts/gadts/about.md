# About

*GADT* stands for "generalized algebraic data type".
It is a [variant][concept-variants] in which each constructor decides for itself what the [type parameter][concept-type-parameters] is.

## The problem

This type describes small calculations:

```ocaml
type simple =
  | Number of int
  | Truth of bool
  | Add of simple * simple
  | If of simple * simple * simple
```

`Add (Number 1, Truth true)` makes no sense, but the compiler accepts it.
A function that calculates the result has another problem.
It should return an `int` for some values, and a `bool` for others.

## Constructors with their own type

A GADT writes the type of each constructor, like that of a function:

```ocaml
type _ expr =
  | Number : int -> int expr
  | Truth : bool -> bool expr
  | Add : int expr * int expr -> int expr
  | Less : int expr * int expr -> bool expr
  | If : bool expr * 'a expr * 'a expr -> 'a expr
```

- The `_` says that `expr` has one parameter.
- `Number 3` is an `int expr`, a calculation with an integer as its result.
- `Less` takes two of those, and makes a `bool expr`.
- `If` works for any type, but both branches must have the same one.

Now `Add (Number 1, Truth true)` is a type error:

```text
Error: This constructor has type bool expr
       but an expression was expected of type int expr
       Type bool is not compatible with type int
```

## Using it

```ocaml
let rec eval : type a. a expr -> a = function
  | Number n -> n
  | Truth b -> b
  | Add (x, y) -> eval x + eval y
  | Less (x, y) -> eval x < eval y
  | If (condition, yes, no) -> if eval condition then eval yes else eval no
```

```ocaml
eval (Add (Number 1, Number 2)) (* => 3 *)
eval (Less (Number 1, Number 2)) (* => true *)
eval (If (Less (Number 3, Number 2), Number 10, Number 20)) (* => 20 *)
```

The type of the result depends on the argument: an `int expr` gives an `int`, and a `bool expr` gives a `bool`.

In each case of the match, the compiler learns something.
After `Number n`, it knows that `a` is `int`, so `n` is a right answer.
After `Truth b`, it knows that `a` is `bool`.

### `type a.`

The annotation `type a. a expr -> a` is necessary.
It says that the function works for every type `a`, and that `a` may stand for different types in the different cases.
Without it, the compiler decides on one type at the first case, and the next one gives an error:

```text
Error: This pattern matches values of type bool expr
       but a pattern was expected which matches values of type int expr
       Type bool is not compatible with type int
```

## Leaving out impossible cases

The compiler knows which constructors are possible for a type:

```ocaml
let negate (e : bool expr) : bool expr =
  match e with
  | Truth b -> Truth (not b)
  | Less (x, y) -> Less (y, Add (x, Number 1))
  | If (condition, yes, no) -> If (condition, no, yes)
```

There is no warning about `Number` and `Add`, because a `bool expr` cannot be one of those.

## Hiding a type

A constructor can also have a type variable that does not appear in its result:

```ocaml
type showable = Showable : 'a * ('a -> string) -> showable

let show (Showable (value, to_string)) = to_string value
```

```ocaml
List.map ~f:show [Showable (3, Int.to_string); Showable (true, Bool.to_string)]
(* => ["3"; "true"] *)
```

The [list][concept-lists] holds values of different types.
Nobody knows any more which types they were, but each comes with a function that fits.
This is called an *existential type*.

## When is it worth it?

GADTs make some mistakes impossible, and can avoid checks when the program runs.
Typical uses are interpreters, typed messages between programs, and libraries such as those for formatted printing: the type of a format string says which arguments must follow.

They have their price:

- functions need annotations, and error messages are hard to understand;
- a value from outside, such as a text that a user has typed, is difficult to turn into an `'a expr`, since its type depends on the text.

Try an ordinary variant first.
Often, two separate types, one for numbers and one for truth values, do the job as well.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-type-parameters]: https://exercism.org/tracks/ocaml/concepts/type-parameters
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
