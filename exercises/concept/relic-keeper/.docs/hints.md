# Hints

## General

- The CS3110 textbook has a chapter about [functors][ref-cs3110-functors].
- The [Functors concept][concept-functors] shows how to define a functor, and how to apply it.

## 1. Account for the lanterns

- These are ordinary functions for a record, inside a module, as in the [Modules concept][concept-modules].

## 2. Account for the chimes

- Division of integers leaves out the fraction.

## 3. Add up the sparks

- Inside the functor, the functions for a relic are in the module `R`.
- Go through the list with a fold, as in the [Folds concept][concept-folds].

## 4. Write a status line

- Both parts come from functions in `R`, and the number has to be [turned into a string][ref-base-int-to-string].

## 5. Find the relic that draws the most

- [`List.reduce`][ref-base-list-reduce] compares two relics at a time, and deals with an empty list.
- A small helper function can choose one of two relics.
  Which one should it return if both draw the same?
- The result is the label, and not the relic itself.

## 6. Make a keeper for the chimes

- Applying a functor looks like calling a function, but with modules.
- The module needs no module type of its own, since the `.mli` file already says what it is.

[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-functors]: https://exercism.org/tracks/ocaml/concepts/functors
[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
[ref-base-int-to-string]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html#val-to_string
[ref-base-list-reduce]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-reduce
[ref-cs3110-functors]: https://cs3110.github.io/textbook/chapters/modules/functors.html
