# Hints

## General

- The OCaml website has a page about [labels][ref-ocaml-labels].
- The [Labelled Arguments concept][concept-labelled-arguments] shows how to define a function with labels.
- In the stub, `~color:_` is a labelled parameter without a name.
  Give it one to be able to use it.

## 1. Find the wines of a color

- One of the [functions for lists][ref-base-list-filter] keeps the elements that you want.
- `=` does not work on colors, so write a function that tells whether two colors are the same.
  The [Variants concept][concept-variants] shows how to match constructors.

## 2. Find the wines from a country

- The countries are strings.

## 3. Find the wines from a range of years

- The years are integers, so the usual operators work.
- Two conditions have to be true at the same time.

## 4. Find the wines of a color from a country

- Two of your functions can do the work, one after the other.
- When a variable has the same name as a label, you do not have to write it twice.

## 5. List the names of some wines

- `condition` is a function, so you can give it to another function.
- There are two steps: choose the wines, and then take their names.

[concept-labelled-arguments]: https://exercism.org/tracks/ocaml/concepts/labelled-arguments
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
[ref-base-list-filter]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-filter
[ref-ocaml-labels]: https://ocaml.org/docs/labels
