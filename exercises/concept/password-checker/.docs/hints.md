# Hints

## General

- The functions for results are in the module [`Result`][ref-base-result].
- The [Results concept][concept-results] shows how to make a result, and how to take it apart.

## 1. Check the length

- Both branches of the `if` have to return a result.

## 2. Check all the rules

- A [function for strings][ref-base-string-exists] tells whether at least one character has a certain property.
- The module `Char` has functions for letters and digits, but the symbols need a function of your own.
  The [Chars concept][concept-chars] shows how to match characters.
- The order of your checks decides which rule is reported.

## 3. Hide the password

- One of the [functions for results][ref-base-result-map] changes only an `Ok` value.
- The asterisks can be made from the characters of the password, or from its length.

## 4. Explain the broken rule

- Write a function from a rule to its text first.
- Another of the [functions for results][ref-base-result-map-error] changes only an `Error`.

## 5. Tell the user

- The functions from tasks 2, 3 and 4 can follow each other.
- At the end, you have a result with a string in both cases.

[concept-chars]: https://exercism.org/tracks/ocaml/concepts/chars
[concept-results]: https://exercism.org/tracks/ocaml/concepts/results
[ref-base-result]: https://ocaml.org/p/base/latest/doc/base/Base/Result/index.html
[ref-base-result-map]: https://ocaml.org/p/base/latest/doc/base/Base/Result/index.html#val-map
[ref-base-result-map-error]: https://ocaml.org/p/base/latest/doc/base/Base/Result/index.html#val-map_error
[ref-base-string-exists]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-exists
