# Hints

## General

- The OCaml website has a page about [error handling][ref-ocaml-error-handling].
- The [Exceptions concept][concept-exceptions] shows how to raise exceptions and how to handle them.

## 1. Calculate an average

- Match the empty list first.
- The [Recursion concept][concept-recursion] shows how to go through a list to add it up.
- One function raises the exception `Failure` with a message.

## 2. Evaluate an operation

- The operations are strings, which can be matched directly.
- `raise` takes the exception.
  If it holds data, it needs parentheses.
- You do not have to do anything about a division by zero.

## 3. Show the calculation

- The function from task 2 calculates the result.
- Handle only the one exception that this task asks for.
- [`Printf.sprintf`][ref-stdlib-sprintf] can put the four parts together, as in the [String Formatting concept][concept-string-formatting].

## 4. Report the errors

- Each exception becomes an `Error`, and what `calculate` returns becomes an `Ok`.
- The pattern for an exception can name its data.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-recursion]: https://exercism.org/tracks/ocaml/concepts/recursion
[concept-string-formatting]: https://exercism.org/tracks/ocaml/concepts/string-formatting
[ref-ocaml-error-handling]: https://ocaml.org/docs/error-handling
[ref-stdlib-sprintf]: https://ocaml.org/manual/5.5/api/Printf.html#VALsprintf
