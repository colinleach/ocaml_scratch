# About

A name that is defined with `let` always has the same value.
Sometimes a value has to change while the program runs, such as the score in a game.
For this, OCaml has *references*.

A reference is a small box that holds one value.
The box stays the same, but its content can be replaced:

```ocaml
let score = ref 0
```

```ocaml
!score (* => 0 *)
```

- `ref 0` makes a new box with 0 in it.
- `!score` gives the content.
- `score := 5` replaces the content.

The type of `score` is `int ref`, not `int`.
So `score + 1` is a type error, and you have to write `!score + 1`:

```ocaml
let add_points points = score := !score + points
```

On the left of `:=` is the box, and on the right is a value, so there is a `!` only on the right.

`!` has nothing to do with "not", which is `not` in OCaml.

For integers, there are two shortcuts: `Int.incr score` adds 1, and `Int.decr score` subtracts 1.

## `unit`

`score := 5` changes something, but it has no interesting result.
In OCaml every expression has a value, so there is a special one for this case: `()`, the only value of the type `unit`.

A function that only changes something returns `unit`, so `add_points` has the type `int -> unit`.
What such a function does, besides returning a value, is called a *side effect*.
Printing is another example.

A function with nothing to take has `()` as its parameter:

```ocaml
let reset () = score := 0
```

`reset ()` calls it.
Without the `()`, `reset` is the function itself, and nothing happens.

## One thing after another

`;` stands between two expressions.
The first is evaluated for its side effect, and the value of the second is the value of the whole:

```ocaml
let add_and_show points =
  add_points points;
  "The score is now " ^ Int.to_string !score
```

```ocaml
add_and_show 5 (* => "The score is now 5" *)
add_and_show 2 (* => "The score is now 7" *)
```

The semicolon goes *between* expressions, not after each of them.
The one before it should have the type `unit`, or the compiler warns that a value is lost.
If that is what you want, use `ignore`, as in `ignore (add_and_show 5);`.

Because `add_and_show` has a side effect, the same call gives different results.
This never happens with a function that has no side effects, and uses no values that change.

## With `if`

An `if` without an `else` is allowed if its branch has the type `unit`:

```ocaml
let add_bonus () = if !score > 5 then score := !score + 10
```

When there are two things to do in a branch, put them in parentheses, or between `begin` and `end`, which mean the same:

```ocaml
let penalty () =
  if !score > 10 then begin
    score := !score - 10;
    "Ten points lost"
  end
  else "Nothing to lose"
```

```ocaml
add_bonus () (* => () *)
penalty () (* => "Ten points lost" *)
penalty () (* => "Nothing to lose" *)
```

This matters, since `if a then b; c` means `(if a then b); c`: `c` is evaluated in any case.

## Two names for one box

A second name for a reference does not make a second box:

```ocaml
let mine = ref 1
let yours = mine
let copy = ref !mine
```

```ocaml
yours := 100;
!mine
(* => 100 *)
```

```ocaml
!copy (* => 1 *)
```

`mine` and `yours` are the same box, which is called *aliasing*.
`copy` is a new box, which was filled with what was in the old one at that moment.

For the same reason, a function can change a reference that is given to it:

```ocaml
let double_content box = box := 2 * !box
```

```ocaml
double_content mine;
!mine
(* => 200 *)
```

`phys_equal a b` tells whether `a` and `b` are the same box.
To compare the contents, write `!a = !b`.

## Hiding a reference

A function can return another function, as the [Higher-Order Functions concept][concept-higher-order-functions] shows.
A reference can be local to the one that is returned, so that nobody else can change it:

```ocaml
let make_counter () =
  let count = ref 0 in
  fun () ->
    Int.incr count;
    !count
```

```ocaml
let next = make_counter ()
```

```ocaml
next () (* => 1 *)
next () (* => 2 *)
```

Each call of `make_counter` makes a counter of its own.

## Mostly without

In OCaml, references are the exception, not the rule.
To add up a [list][concept-lists], you do not need a variable that changes, since [recursion][concept-recursion] or a [fold][concept-folds] does it.
A function without side effects is easier to understand and to test, because its result depends only on its arguments.

References are useful:

- for something that really changes over time, such as the state of a game, or a counter for new numbers;
- inside a function, when the version without is much harder to write.

Then nobody outside notices the difference.

Two other values that can change are described in the concepts about [mutable fields][concept-mutable-fields] and [arrays][concept-arrays].

[concept-arrays]: https://exercism.org/tracks/ocaml/concepts/arrays
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-higher-order-functions]: https://exercism.org/tracks/ocaml/concepts/higher-order-functions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-mutable-fields]: https://exercism.org/tracks/ocaml/concepts/mutable-fields
[concept-recursion]: https://exercism.org/tracks/ocaml/concepts/recursion
