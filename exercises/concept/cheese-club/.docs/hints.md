# Hints

## General

- The functions for lists are in the module [`List`][ref-base-list].
- The [Higher-Order Functions concept][concept-higher-order-functions] shows what each of them does.
- An anonymous function needs parentheses, right after the label.

## 1. Read the ratings

- A function in the module `Int` turns a string into an option, as the [Options concept][concept-options] shows.
- One of the functions for lists keeps the content of each `Some`, and leaves out each `None`.

## 2. Recognize an emphatic customer

- Something has to be true for [every element][ref-base-list-for-all] of the list.

## 3. Pick out the emphatic customers

- You want to [keep][ref-base-list-filter] some elements, and leave out the others.
- Each element is itself a list, and you already have a function that takes such a list.

## 4. Change ratings to binary

- The result has one element for [each element][ref-base-list-map] of the list.

## 5. Make a matrix

- The function that you need for each row exists already.

## 6. Find the score of a cheese

- You want to know [how many][ref-base-list-count] rows have a 1 in a certain place.
- A function for one row can use the position, although it is not one of its own parameters.
- [`List.nth`][ref-base-list-nth] returns the element at a position, as an option.

[concept-higher-order-functions]: https://exercism.org/tracks/ocaml/concepts/higher-order-functions
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[ref-base-list]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html
[ref-base-list-count]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-count
[ref-base-list-filter]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-filter
[ref-base-list-for-all]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-for_all
[ref-base-list-map]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-map
[ref-base-list-nth]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-nth
