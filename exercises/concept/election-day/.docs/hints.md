# Hints

## General

- The CS3110 textbook has a chapter about [references][ref-cs3110-refs].
- The [References concept][concept-references] shows how to make, read and change a reference.
- If an error message says that a value has type `int ref` where an `int` was expected, a `!` is missing.

## 1. Create a vote counter

- One word makes a new reference.

## 2. Get the number of votes

- Match the option, as in the [Options concept][concept-options].
- What is inside `Some` is a counter, not a number.

## 3. Add votes

- The new content depends on the old one.

## 4. Move a vote

- First check whether there is a vote to move.
- There are two things to do in the branch, and both belong to the `if`.

## 5. Display the result

- The number has to be [turned into a string][ref-base-int-to-string].

## 6. Close a counter

- When the counter is 0, it is too late to find out how many votes it had.
- `;` puts one thing after another, and the value of the last one is the result.

[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
[ref-base-int-to-string]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html#val-to_string
[ref-cs3110-refs]: https://cs3110.github.io/textbook/chapters/mut/refs.html
