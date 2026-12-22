# Hints

## General

- The functions for strings are in the module [`String`][ref-base-string].
- In the documentation, an argument that starts with a name and a colon, such as `prefix:t`, is a labelled one.
- A function that you wrote for an earlier task can be called in a later one.

## 1. Get the log level from a log line

- There are only three levels, so you can find out which of them the line [starts with][ref-base-string-is-prefix].
- To choose between three results, use `else if`, from the [Conditionals concept][concept-conditionals].

## 2. Get the message from a log line

- The message starts at a different position for each level, but always just as far after the end of the level.
- You know the [length][ref-base-string-length] of the level, so you can work out how many characters to [drop][ref-base-string-drop-prefix].
  Count the brackets, the colon and the space too.

## 3. Reformat a log line

- You already have functions that find the two parts.
- There is a function that changes a string to [lower case][ref-base-string-lowercase].

## 4. Convert to the short format

- To compare two strings, use a [function][ref-base-string-equal], since `=` is only for integers.

## 5. Convert back to the long format

- The number is always a single digit, so it is the [first character][ref-base-string-prefix] of the line.
- The message starts after the digit and the colon.

[concept-conditionals]: https://exercism.org/tracks/ocaml/concepts/conditionals
[ref-base-string]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html
[ref-base-string-drop-prefix]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-drop_prefix
[ref-base-string-equal]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-equal
[ref-base-string-is-prefix]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-is_prefix
[ref-base-string-length]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-length
[ref-base-string-lowercase]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-lowercase
[ref-base-string-prefix]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-prefix
