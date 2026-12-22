# About

An *array* holds a fixed number of values of the same type.
You can get and replace the element at any position, and both are fast.

```ocaml
let primes = [|2; 3; 5; 7|]
```

An array is written like a [list][concept-lists], but with a bar inside each bracket.
The type of `primes` is `int array`.

## Getting and replacing elements

Positions are counted from 0, and go in parentheses after a dot:

```ocaml
primes.(0) (* => 2 *)
primes.(3) (* => 7 *)
```

`<-` replaces an element.
This changes the array itself, and has the type `unit`:

```ocaml
primes.(0) <- 11;
primes
(* => [|11; 3; 5; 7|] *)
```

A position that does not exist raises an [exception][concept-exceptions]:

```text
Fatal error: exception Invalid_argument("index out of bounds")
```

`Array.get primes 0` and `Array.set primes 0 11` do the same as the short forms.

## Making an array

```ocaml
Array.create ~len:3 "-" (* => [|"-"; "-"; "-"|] *)
Array.init 5 ~f:(fun i -> i * i) (* => [|0; 1; 4; 9; 16|] *)
Array.of_list [1; 2; 3] (* => [|1; 2; 3|] *)
```

`Array.create` puts the same value everywhere.
`Array.init` calls a function with each position, to find out the element there.

The length of an array cannot change.
`Array.append` joins two arrays, but it makes a new one, and copies everything.

## Functions for arrays

The module [`Array`][ref-base-array] has many of the functions that `List` has, with the same names and labels.
These leave the array as it is, and return something new:

```ocaml
let numbers = [|4; 8; 15; 16|]
```

```ocaml
Array.length numbers (* => 4 *)
Array.map numbers ~f:Int.succ (* => [|5; 9; 16; 17|] *)
Array.filter numbers ~f:(fun n -> n > 10) (* => [|15; 16|] *)
Array.fold numbers ~init:0 ~f:( + ) (* => 43 *)
Array.exists numbers ~f:(fun n -> n > 20) (* => false *)
Array.find numbers ~f:(fun n -> n > 4) (* => Some 8 *)
Array.findi numbers ~f:(fun _ n -> n > 4) (* => Some (1, 8) *)
Array.sub numbers ~pos:1 ~len:2 (* => [|8; 15|] *)
Array.to_list numbers (* => [4; 8; 15; 16] *)
```

The function for `Array.findi` gets the position too, and the result holds the position and the element.

These change the array, and return `unit`:

- `Array.swap numbers 0 3` exchanges two elements, given their positions.
- `Array.sort numbers ~compare:Int.compare` sorts the array.
- `Array.rev_inplace numbers` reverses it.
- `Array.fill numbers ~pos:0 ~len:2 9` puts the same value at several positions.

Look at the type to find out which kind a function is.
Unlike `List.sort`, which returns a new list, `Array.sort` returns `unit`.

## Sharing

An array is a value that changes, so the same rules apply as for a [reference][concept-references].
A second name does not make a copy, and a function can change an array that is given to it:

```ocaml
let same = numbers
let copy = Array.copy numbers
```

```ocaml
same.(0) <- 100;
(numbers.(0), copy.(0))
(* => (100, 4) *)
```

If you want to change an array, but your caller does not expect that, change a copy.

## Arrays of arrays

A grid can be an array of rows, each of which is an array.
There is a trap here:

```ocaml
let wrong = Array.create ~len:2 (Array.create ~len:3 0)
```

```ocaml
wrong.(0).(0) <- 1;
wrong
(* => [|[|1; 0; 0|]; [|1; 0; 0|]|] *)
```

Both positions hold the *same* row, so a change shows in both.
`Array.init` makes a new row each time, and `Array.make_matrix` does the whole job:

```ocaml
let grid = Array.make_matrix ~dimx:2 ~dimy:3 0
```

```ocaml
grid.(0).(0) <- 1;
grid
(* => [|[|1; 0; 0|]; [|0; 0; 0|]|] *)
```

## Patterns

Array patterns look like arrays, and match only arrays of the same length:

```ocaml
let is_pair array =
  match array with
  | [|_; _|] -> true
  | _ -> false
```

There is nothing like `first :: rest` for arrays, so recursion works with positions instead.

## List or array?

|                       | List                        | Array             |
| --------------------- | --------------------------- | ----------------- |
| Length                | grows at the front          | fixed             |
| Elements              | cannot be replaced          | can be replaced   |
| Element at a position | slow, except near the front | fast              |
| Matching              | `first :: rest`             | only whole arrays |

Lists are the usual choice in OCaml.
Use an array when you need elements by their position, or have to change them again and again, as in a game board, a table or an image.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
[ref-base-array]: https://ocaml.org/p/base/latest/doc/base/Base/Array/index.html
