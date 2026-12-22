# About

Often a task has several steps, and each of them can fail.
If one step fails, the others make no sense, and the whole task fails with the same error.

Suppose that the width and the height of a board arrive as text.
These functions check them:

```ocaml
let parse_number text =
  match Int.of_string_opt text with
  | Some n -> Ok n
  | None -> Error (text ^ " is not a number")

let check_positive n = if n > 0 then Ok n else Error "too small"
```

Written with `match`, the steps move further and further to the right, and most of the lines only pass on an error:

```ocaml
let area width height =
  match parse_number width with
  | Error message -> Error message
  | Ok width ->
    (match parse_number height with
     | Error message -> Error message
     | Ok height ->
       (match check_positive (width * height) with
        | Error message -> Error message
        | Ok area -> Ok area))
```

## Bind

`Result.bind` does this for one step.
It takes a result, and a function for the next step:

```ocaml
Result.bind (Ok "42") ~f:parse_number (* => Ok 42 *)
Result.bind (Ok "x") ~f:parse_number (* => Error "x is not a number" *)
Result.bind (Error "no text") ~f:parse_number (* => Error "no text" *)
```

- For `Ok x`, it calls the function with `x`, and returns what the function returns.
- For an `Error`, it returns the error, and does not call the function.

Since the function returns a result, another step can follow.

## `let*`

With `Result.bind` alone, the function for the next step contains all the steps after it, and there are still many parentheses.
OCaml has a special form of `let` for this.
It has to be defined first, usually like this:

```ocaml
let ( let* ) result f = Result.bind result ~f
```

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

OCaml translates `let* x = e in body` to `( let* ) e (fun x -> body)`.
So everything after `in` is the function for the next step.

### What `let*` needs

- On its right, there is a result.
  For a step that cannot fail, use a plain `let`.
- After `in`, the whole expression has to be a result too.
  If the last step gives a plain value, wrap it in `Ok`.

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

If you forget the `Ok`, the compiler says that an expression of type `int` should have been a result.

All the steps must have the same type of error.
`Result.map_error` can change it where it does not fit.

If only success or failure matters, and not the value, the pattern can be `_`:

```ocaml
let checked_area width height =
  let* _ = check_positive width in
  let* _ = check_positive height in
  Ok (width * height)
```

```ocaml
checked_area 3 (-4) (* => Error "too small" *)
```

### `let+`

`let+` is usually defined with `Result.map`, for a last step that cannot fail:

```ocaml
let ( let+ ) result f = Result.map result ~f

let double_width text =
  let+ width = parse_number text in
  2 * width
```

```ocaml
double_width "21" (* => Ok 42 *)
```

Here the last line is a plain value, without `Ok`.

You can define `let*` for options in the same way, with `Option.bind`.
In one part of a program, it can have only one meaning, so the definition often stands inside the function that needs it.

## `>>=` and `>>|`

There are also operators for `bind` and `map`, which you will see in older code.
They have to be opened, as in `Result.( ... )`:

```ocaml
Result.(parse_number "42" >>= check_positive) (* => Ok 42 *)
Result.(parse_number "42" >>| Int.succ) (* => Ok 43 *)
Option.(Int.of_string_opt "42" >>| Int.succ) (* => Some 43 *)
```

They are like `|>`, from the [Pipelines concept][concept-pipelines], but for results: `>>=` passes the value on to a step that can fail, and `>>|` to one that cannot.
They are good for short chains, when each step needs only the result of the step before.

## `let%bind`

Programs by Jane Street, the company behind `Base`, write `let%bind` and `let%map` instead:

```text
let%bind width = parse_number width in
let%map height = parse_number height in
width * height
```

This is an extension of the language by a tool called `ppx_let`, which is older than `let*`.
It is not available on Exercism.

## Monads

Options and results have something in common: a type with a value inside it, a way to put a value in (`Some` or `Ok`), and `bind`, to go on with the value.
Such a type is called a [*monad*][wiki-monad].

Many other types follow the same plan.
For lists, `bind` is `List.concat_map`.
Libraries for programs that do several things at once, such as Lwt and Async, have a type for "a value that will be there later", and there too `let*` joins the steps.
You do not need the theory to use them, only the picture: `let*` means "and then".

[concept-pipelines]: https://exercism.org/tracks/ocaml/concepts/pipelines
[wiki-monad]: https://en.wikipedia.org/wiki/Monad_(functional_programming)
