# Hints

## General

- The CS3110 textbook has a section about [pipelining][ref-cs3110-pipelining].
- The [Pipelines concept][concept-pipelines] shows what a step in a pipeline can be.
- The functions for strings are in the module [`String`][ref-base-string].

## 1. Get the first letter of a name

- One function [removes the spaces][ref-base-string-strip] around a string.
- Another gives the [first characters][ref-base-string-prefix] of a string, but it takes the string first.
  An anonymous function can put the arguments in the right order.

## 2. Turn the letter into an initial

- The function from task 1 can be the first step.
- `Printf.sprintf`, from the [String Formatting concept][concept-string-formatting], can be partially applied to a format.

## 3. Find the initials of a full name

- Turn the full name into a list of names first.
- The function from task 2 works on each of them.
- At the end, join the list again.

## 4. Put the initials into the heart

- A string can run over several lines of code, and keeps the line breaks and the spaces.
  Do not end the lines with a backslash, which would remove the spaces at the start of the next line.
- Copy the heart from the instructions, and replace the initials.

[concept-pipelines]: https://exercism.org/tracks/ocaml/concepts/pipelines
[concept-string-formatting]: https://exercism.org/tracks/ocaml/concepts/string-formatting
[ref-base-string]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html
[ref-base-string-prefix]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-prefix
[ref-base-string-strip]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-strip
[ref-cs3110-pipelining]: https://cs3110.github.io/textbook/chapters/hop/pipelining.html
