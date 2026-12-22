# Introduction

## Loops

A loop does something again and again.
OCaml has two kinds, `for` and `while`.
A loop is used for what it *does*: its value is always `()`.

### `for`

```ocaml
let sum_of_squares n =
  let total = ref 0 in
  for i = 1 to n do
    total := !total + (i * i)
  done;
  !total
```

```ocaml
sum_of_squares 3 (* => 14 *)
```

The part between `do` and `done` runs once for each value of `i`, from 1 to `n`.
Both bounds are included.
If the first bound is larger than the second, the loop does nothing.

Because the loop has no value, the result is collected in a [reference][concept-references].
After `done` there is a `;`, and then the result.

With `downto` in place of `to`, `i` goes down.
The step is always 1 or -1.

### Going through an array

The positions of an [array][concept-arrays] go from 0 to its length *minus 1*:

```ocaml
let double_all numbers =
  for i = 0 to Array.length numbers - 1 do
    numbers.(i) <- 2 * numbers.(i)
  done
```

```ocaml
let numbers = [|1; 2; 3|]
```

```ocaml
double_all numbers;
numbers
(* => [|2; 4; 6|] *)
```

If you need only the elements, and not the positions, `Array.iter` calls a function for each of them:

```ocaml
let count_negative numbers =
  let count = ref 0 in
  Array.iter numbers ~f:(fun n -> if n < 0 then Int.incr count);
  !count
```

```ocaml
count_negative [|3; -1; -4|] (* => 2 *)
```

### `while`

`while` goes on as long as its condition is `true`:

```ocaml
let position_of_zero numbers =
  let i = ref 0 in
  while !i < Array.length numbers && numbers.(!i) <> 0 do
    Int.incr i
  done;
  if !i < Array.length numbers then Some !i else None
```

```ocaml
position_of_zero [|4; 7; 0; 1; 0|] (* => Some 2 *)
position_of_zero [|4; 7|] (* => None *)
```

Something in the body has to change the condition, or the loop never ends.
There is no `break` in OCaml, so the condition has to say when to stop.
`&&` looks at its right side only if the left side is `true`, so the loop never looks for an element after the end.

### Do you need a loop?

Loops are much less common in OCaml than in languages such as Python or Java.
For a result from all the elements, a [fold][concept-folds] is usually shorter, and there is no reference to keep track of.
A loop is the natural choice for changing an array in place.

[concept-arrays]: https://exercism.org/tracks/ocaml/concepts/arrays
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
