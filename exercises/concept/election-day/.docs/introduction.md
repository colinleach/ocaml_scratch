# Introduction

## References

A name that is defined with `let` always has the same value.
When a value has to change while the program runs, use a *reference*, which is a small box for one value:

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
So you write `!score + 1`, not `score + 1`:

```ocaml
let add_points points = score := !score + points
```

For integers, `Int.incr score` adds 1, and `Int.decr score` subtracts 1.

### `unit`

`score := 5` changes something, but it has no interesting result.
Its value is `()`, the only value of the type `unit`.
So `add_points` has the type `int -> unit`.

A function with nothing to take has `()` as its parameter:

```ocaml
let reset () = score := 0
```

`reset ()` calls it.

### One thing after another

`;` stands between two expressions.
Do not put one after the last expression, or the compiler reports a syntax error further down in the file.
The first is evaluated for what it changes, and the value of the second is the value of the whole:

```ocaml
let add_and_show points =
  add_points points;
  "The score is now " ^ Int.to_string !score
```

```ocaml
add_and_show 5 (* => "The score is now 5" *)
add_and_show 2 (* => "The score is now 7" *)
```

The steps can come after a local definition, and all of them can use its name:

```ocaml
let add_bonus points =
  let bonus = 2 * points in
  add_points bonus;
  "Bonus: " ^ Int.to_string bonus
```

```ocaml
add_bonus 5 (* => "Bonus: 10" *)
```

### With `if`

An `if` without an `else` is allowed if its branch has the type `unit`, because its value is `()` when the condition is `false`.
When there are two things to do in a branch, put them between `begin` and `end`:

```ocaml
let start_again_after limit =
  if !score > limit then begin
    reset ();
    add_points 1
  end
```

Without `begin` and `end`, only the first of them would belong to the `if`.

### Sharing a reference

A function can change a reference that is given to it:

```ocaml
let double_content box = box := 2 * !box

let lives = ref 3
```

```ocaml
double_content lives;
!lives
(* => 6 *)
```

The function gets the box itself, not a copy.
In the same way, `let same = lives` gives the box a second name, and does not make a new one.
