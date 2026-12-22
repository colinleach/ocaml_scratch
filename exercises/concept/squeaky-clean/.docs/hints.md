# Hints

## General

- The functions for characters are in the module [`Char`][ref-base-char], and those for strings in [`String`][ref-base-string].
- The [Chars concept][concept-chars] shows how to apply a function to each character of a string.
- A character has single quotes, and a string has double quotes.

## 1. Replace the hyphens

- The result has [one character for each character][ref-base-string-map] of the name.
- The function for one character returns it unchanged, unless it is a hyphen.

## 2. Remove the whitespace

- You want to [keep][ref-base-string-filter] some characters, and leave out the others.
- `not` turns a `bool` into its opposite, as the [Booleans concept][concept-booleans] shows.

## 3. Convert camel case to snake case

- One character can become two, so the function for it has to [return a string][ref-base-string-concat-map].
- A range matches all the capital letters.
- The functions in `Char` return characters, which have to be turned into strings before you can join them.

## 4. Check if a character is allowed

- A range and two characters can share a case.

## 5. Clean a name

- Use the functions from the other tasks, one after the other.
- `let ... in` can name the result of each step.

[concept-booleans]: https://exercism.org/tracks/ocaml/concepts/booleans
[concept-chars]: https://exercism.org/tracks/ocaml/concepts/chars
[ref-base-char]: https://ocaml.org/p/base/latest/doc/base/Base/Char/index.html
[ref-base-string]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html
[ref-base-string-concat-map]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-concat_map
[ref-base-string-filter]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-filter
[ref-base-string-map]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-map
