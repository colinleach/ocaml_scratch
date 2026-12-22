# About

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

## The type

The type has two parts, one for each case, in parentheses:

```text
val divide : int -> int -> (int, string) Result.t
```

This is "an integer, or else a string".
`Ok` and `Error` are the constructors of an ordinary [variant][concept-variants]:

```text
type ('a, 'b) t =
  | Ok of 'a
  | Error of 'b
```

In messages, you will also see this type as `(int, string) result`, which means the same.

All the `Ok` values that a function returns have one type, and all its `Error` values have one type, but the two can differ.

## What went wrong

A string is the simplest kind of error, and good enough if somebody is only going to read it.

If the program has to react to different errors in different ways, a variant is better.
The compiler then checks that no error is forgotten:

```ocaml
type problem =
  | Not_a_number of string
  | Too_young of int

let parse_age text =
  match Int.of_string_opt text with
  | None -> Error (Not_a_number text)
  | Some age when age < 18 -> Error (Too_young age)
  | Some age -> Ok age
```

```ocaml
parse_age "21" (* => Ok 21 *)
parse_age "12" (* => Error (Too_young 12) *)
parse_age "ten" (* => Error (Not_a_number "ten") *)
```

## Using a result

Like an option, a result has to be taken apart before you can use what is in it:

```ocaml
let describe result =
  match result with
  | Ok age -> "Welcome, you are " ^ Int.to_string age
  | Error (Too_young age) -> "Come back in " ^ Int.to_string (18 - age) ^ " years"
  | Error (Not_a_number text) -> "What does \"" ^ text ^ "\" mean?"
```

```ocaml
describe (parse_age "12") (* => "Come back in 6 years" *)
```

So the caller cannot overlook that something may go wrong.

## Functions for results

The module [`Result`][ref-base-result] has functions like those in `Option`.

`Result.map` applies a function to an `Ok` value, and leaves an `Error` as it is:

```ocaml
Result.map (Ok 21) ~f:Int.to_string (* => Ok "21" *)
Result.map (Error "missing") ~f:Int.to_string (* => Error "missing" *)
```

`Result.map_error` does the opposite: it changes an `Error`, and leaves `Ok` as it is.
It is useful to turn one kind of error into another:

```ocaml
let problem_text problem =
  match problem with
  | Not_a_number text -> text ^ " is not a number"
  | Too_young _ -> "too young"
```

```ocaml
Result.map_error (parse_age "ten") ~f:problem_text (* => Error "ten is not a number" *)
Result.map_error (parse_age "21") ~f:problem_text (* => Ok 21 *)
```

`Result.bind` is for a step that can fail itself:

```ocaml
let half n = if n % 2 = 0 then Ok (n / 2) else Error "odd"
```

```ocaml
Result.bind (Ok 6) ~f:half (* => Ok 3 *)
Result.bind (Ok 7) ~f:half (* => Error "odd" *)
Result.bind (Error "missing") ~f:half (* => Error "missing" *)
```

The [Binding Operators concept][concept-binding-operators] shows how to write many such steps in a readable way.

A few more:

| Call                                          | Result                 |
| --------------------------------------------- | ---------------------- |
| `Result.is_ok (Ok 1)`                         | `true`                 |
| `Result.ok (Ok 1)`                            | `Some 1`               |
| `Result.ok (Error "no")`                      | `None`                 |
| `Result.of_option None ~error:"no"`           | `Error "no"`           |
| `Result.all [Ok 1; Ok 2]`                     | `Ok [1; 2]`            |
| `Result.all [Ok 1; Error "a"; Error "b"]`     | `Error "a"`            |

`Result.all` turns a [list][concept-lists] of results into one result: either all the values, or the first error.

## Option, result or exception?

- Use an option when there is only one possible reason, as when a search finds nothing.
- Use a result when something can go wrong in several ways, or the caller may want to report it.
- Use an exception for what should never happen in a correct program.
  See the [Exceptions concept][concept-exceptions].

## `Or_error`

Much code that uses `Base` has the type `int Or_error.t`.
This is the same as `(int, Error.t) Result.t`.
[`Error.t`][ref-base-error] is a type for error messages, which can be put together from parts, and are only turned into a string when they are needed:

```ocaml
let checked_age age = if age < 0 then Or_error.error_string "negative" else Ok age

let show result =
  match result with
  | Ok age -> Int.to_string age
  | Error error -> "Problem: " ^ Error.to_string_hum error
```

```ocaml
show (checked_age (-1)) (* => "Problem: negative" *)
```

It is convenient when nobody has to tell the errors apart.

[concept-binding-operators]: https://exercism.org/tracks/ocaml/concepts/binding-operators
[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
[ref-base-error]: https://ocaml.org/p/base/latest/doc/base/Base/Error/index.html
[ref-base-result]: https://ocaml.org/p/base/latest/doc/base/Base/Result/index.html
