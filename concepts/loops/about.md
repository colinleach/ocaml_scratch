# About

A loop does something again and again.
OCaml has two kinds, `for` and `while`.
Both are used for what they *do*, not for a value: a loop always returns `()`.

## `for`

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

- Both bounds are included.
- If the first bound is larger than the second, the loop does nothing.
- `i` is a new name for each round, and cannot be changed.
- With `downto` in place of `to`, `i` goes down.
- The step is always 1 or -1.
  For another step, calculate with `i`, or use `while`.

Because the loop has no value, the result has to be collected somewhere, here in the [reference][concept-references] `total`.
After `done` there is a `;`, and then the result.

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

Without the `- 1`, the last round raises `Invalid_argument "index out of bounds"`.

## `while`

`while` goes on as long as its condition is `true`:

```ocaml
let count_halvings n =
  let current = ref n in
  let count = ref 0 in
  while !current > 1 do
    current := !current / 2;
    Int.incr count
  done;
  !count
```

```ocaml
count_halvings 100 (* => 6 *)
count_halvings 1 (* => 0 *)
```

The condition is checked before each round, so there may be no round at all.
Something in the body has to change the condition, or the loop never ends.

Use `for` when you know the number of rounds, and `while` when you do not.

## Leaving a loop early

There is no `break`, `continue` or `return` in OCaml.
For a search that can stop early, put the stop into the condition of a `while`:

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

The order of the two conditions matters.
`&&` looks at the second only if the first is `true`, so there is no access after the end of the array.

The other ways are recursion, which simply does not call itself again, and an exception that is raised in the loop and handled outside, as the [Exceptions concept][concept-exceptions] shows.

## The body

The body should have the type `unit`.
If it has another, the value is lost, and the compiler warns you:

```text
Warning 10 [non-unit-statement]: this expression should have type unit.
```

Between `do` and `done`, several expressions can follow each other with `;`, and no parentheses are needed.
An `if` without `else` is common there, with `begin ... end` around its branch if there is more than one thing to do.

## `iter`

To do something for each element, a loop with positions is often not needed:

```ocaml
let log = ref []

let remember text = log := text :: !log
```

```ocaml
List.iter ["a"; "b"] ~f:remember;
!log
(* => ["b"; "a"] *)
```

`List.iter` and `Array.iter` call a function for each element, and return `()`.
`List.iteri` and `Array.iteri` give the function the position too:

```ocaml
Array.iteri numbers ~f:(fun i n -> numbers.(i) <- n + i);
numbers
(* => [|2; 5; 8|] *)
```

## Loop, recursion or fold?

Programmers who come from languages such as Python or Java tend to write loops at first.
In OCaml, they are used much less.

| Task                                     | Usual choice                                             |
| ---------------------------------------- | -------------------------------------------------------- |
| a result from all the elements           | a [fold][concept-folds], or a function like `List.count` |
| a new list or array                      | `map`, `filter`, `init`                                  |
| a search, or steps with a changing state | [recursion][concept-recursion]                           |
| changing an array in place               | `for`                                                    |
| doing something for each element         | `iter`                                                   |
| repeating until something happens        | `while`, or recursion                                    |

`sum_of_squares` above is shorter as a fold:

```ocaml
let sum_of_squares n =
  List.fold (List.range 1 (n + 1)) ~init:0 ~f:(fun total i -> total + (i * i))
```

[concept-arrays]: https://exercism.org/tracks/ocaml/concepts/arrays
[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-recursion]: https://exercism.org/tracks/ocaml/concepts/recursion
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
