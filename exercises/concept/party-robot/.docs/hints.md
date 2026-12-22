# Hints

## General

- Every task can be solved with [`Printf.sprintf`][ref-base-sprintf].
- The documentation of the standard library lists [all the conversions][ref-stdlib-printf].
- The [String Formatting concept][concept-string-formatting] shows how to set a width and a precision.

## 1. Welcome a new guest to the party

- The name is a `string`, so find the conversion for that type.

## 2. Welcome a guest whose birthday is today

- There are two values of different types, and the arguments go in the same order as their conversions.

## 3. Show a line of the guest list

- Each column has a width, which goes between the `%` and the letter.
- Values move to the right of their column unless you ask for the left.

## 4. Give directions

- The first line is the message from task 1.
- Look at how to fill a column with zeros instead of spaces, and how to set the number of digits after the decimal point.
- `\n` starts a new line.
- The arguments of `assign_table` are not in the order in which the message needs them.

[concept-string-formatting]: https://exercism.org/tracks/ocaml/concepts/string-formatting
[ref-base-sprintf]: https://ocaml.org/p/base/latest/doc/base/Base/Printf/index.html#val-sprintf
[ref-stdlib-printf]: https://ocaml.org/manual/5.5/api/Printf.html#VALfprintf
