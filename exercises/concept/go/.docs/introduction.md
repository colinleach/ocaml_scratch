# Introduction

## Binding Operators

Often a task has several steps, and each of them can fail.
If one step fails, the whole task fails with the same error.

These are two such steps:

```ocaml
let parse_number text =
  match Int.of_string_opt text with
  | Some n -> Ok n
  | None -> Error (text ^ " is not a number")

let check_positive n = if n > 0 then Ok n else Error "too small"
```

With a `match` for each step, a function gets long, and most of its lines only pass on an error.

### Bind

`Result.bind` joins a result to the next step.
It takes a result, and a function that returns a result:

```ocaml
Result.bind (Ok "42") ~f:parse_number (* => Ok 42 *)
Result.bind (Ok "x") ~f:parse_number (* => Error "x is not a number" *)
Result.bind (Error "no text") ~f:parse_number (* => Error "no text" *)
```

For `Ok`, it calls the function with the content.
For an `Error`, it returns the error, and does not call the function.

### `let*`

OCaml has a special form of `let` for chains of such steps.
It has to be defined first, and its name is written in parentheses, like that of an operator:

```ocaml
let ( let* ) result f = Result.bind result ~f
```

`f` is everything after the `in`, as a function of the name on the left of the `=`.

This is called a *binding operator*.
Now the steps can be written one below the other:

```ocaml
let area width height =
  let* width = parse_number width in
  let* height = parse_number height in
  check_positive (width * height)
```

```ocaml
area "3" "4" (* => Ok 12 *)
area "3" "four" (* => Error "four is not a number" *)
area "3" "-4" (* => Error "too small" *)
```

Read `let* width = parse_number width in` as "if this is `Ok`, call its content `width` and go on; if it is an `Error`, stop here, and return it".
The new `width` is an integer, and hides the old one, which was a string.

On the right of `let*`, there is always a result.
For a step that cannot fail, use a plain `let`.

After `in`, the whole expression has to be a result too.
If the last step gives a plain value, wrap it in `Ok`:

```ocaml
let perimeter width height =
  let* width = parse_number width in
  let* height = parse_number height in
  let sum = width + height in
  Ok (2 * sum)
```

```ocaml
perimeter "3" "4" (* => Ok 14 *)
```
