# Introduction

## Arrays

An *array* holds a fixed number of values of the same type.
It is written like a [list][concept-lists], but with a bar inside each bracket:

```ocaml
let primes = [|2; 3; 5; 7|]
```

The type of `primes` is `int array`.

### Getting and replacing elements

Positions are counted from 0, and go in parentheses after a dot.
`<-` replaces an element, which changes the array itself:

```ocaml
primes.(3) (* => 7 *)
```

```ocaml
primes.(0) <- 11;
primes
(* => [|11; 3; 5; 7|] *)
```

A position that does not exist raises the exception `Invalid_argument`, with the message "index out of bounds".
The last position is one less than the length:

```ocaml
Array.length primes (* => 4 *)
```

### Making an array

`Array.create` puts the same value everywhere, and `Array.init` calls a function with each position:

```ocaml
Array.create ~len:3 "-" (* => [|"-"; "-"; "-"|] *)
Array.init 5 ~f:(fun i -> i * i) (* => [|0; 1; 4; 9; 16|] *)
```

The length of an array cannot change.

### Functions for arrays

The module `Array` has many of the functions that `List` has.
These return something new:

```ocaml
Array.map [|1; 2; 3|] ~f:(fun n -> 10 * n) (* => [|10; 20; 30|] *)
Array.exists [|1; 2; 3|] ~f:(fun n -> n > 2) (* => true *)
Array.findi [|5; 6; 7|] ~f:(fun _ n -> n > 5) (* => Some (1, 6) *)
Array.fold [|1; 2; 3|] ~init:0 ~f:( + ) (* => 6 *)
Array.to_list [|1; 2; 3|] (* => [1; 2; 3] *)
```

The function for `Array.findi` gets the position and the element.
The result is a [tuple][concept-tuples] of both, in an [option][concept-options].

Others change the array, and return `unit`.
`Array.swap` exchanges the elements at two positions:

```ocaml
Array.swap primes 1 2;
primes
(* => [|11; 5; 3; 7|] *)
```

### Sharing

A function gets the array itself, not a copy, so it can change it for everybody.
If your caller does not expect that, make a copy first, with `Array.copy`, or use a function that returns a new array.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
