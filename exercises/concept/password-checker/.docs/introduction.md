# Introduction

## Results

An [option][concept-options] says that there is no answer, but not why.
A *result* has room for a reason.
It is one of these:

- `Ok x`, where `x` is the answer;
- `Error e`, where `e` says what went wrong.

```ocaml
let divide a b =
  if b = 0 then Error "division by zero" else Ok (a / b)
```

```ocaml
divide 7 2 (* => Ok 3 *)
divide 7 0 (* => Error "division by zero" *)
```

The type of a result has two parts, one for each case.
`divide` returns an `(int, string) Result.t`: an integer, or else a string.

### What went wrong

A string is the simplest kind of error.
If there are several errors, which the program has to tell apart, a [variant][concept-variants] is better:

```ocaml
type problem =
  | Not_a_number
  | Too_young of int

let parse_age text =
  match Int.of_string_opt text with
  | None -> Error Not_a_number
  | Some age when age < 18 -> Error (Too_young age)
  | Some age -> Ok age
```

```ocaml
parse_age "21" (* => Ok 21 *)
parse_age "12" (* => Error (Too_young 12) *)
parse_age "ten" (* => Error Not_a_number *)
```

### Using a result

`match` takes a result apart:

```ocaml
let describe result =
  match result with
  | Ok age -> "Welcome, you are " ^ Int.to_string age
  | Error (Too_young age) -> "Come back in " ^ Int.to_string (18 - age) ^ " years"
  | Error Not_a_number -> "That is not a number"
```

```ocaml
describe (parse_age "12") (* => "Come back in 6 years" *)
```

### Functions for results

`Result.map` applies a function to an `Ok` value, and leaves an `Error` as it is:

```ocaml
Result.map (Ok 21) ~f:Int.to_string (* => Ok "21" *)
Result.map (Error "missing") ~f:Int.to_string (* => Error "missing" *)
```

`Result.map_error` does the opposite: it changes an `Error`, and leaves `Ok` as it is:

```ocaml
Result.map_error (Error "missing") ~f:String.uppercase (* => Error "MISSING" *)
Result.map_error (Ok 21) ~f:String.uppercase (* => Ok 21 *)
```

[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
