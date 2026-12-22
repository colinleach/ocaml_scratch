# Hints

## General

- The [Comparison concept][concept-comparison] shows how to write a comparison function, and what its result means.
- Only the sign of the result matters: the tests accept any positive number in place of 1.

## 1. Compare the power of two cards

- The power is an integer, and the module `Int` has a [comparison function][ref-base-int-compare].

## 2. Find the strongest card

- A [function for lists][ref-base-list-max-elt] finds the largest element, and returns an option.
- It needs to know how to compare two cards, which you have already written.

## 3. Sort the cards by monster

- [`List.sort`][ref-base-list-sort] takes a comparison function.
- The names are strings.

## 4. Put the coolest cards first

- There are two keys here: whether the card is shiny, and its power.
- For `Bool.compare`, `false` comes before `true`.
- `List.sort` puts the smallest element first, and here you want the opposite.

## 5. Compare the shiny power

- The keys are the same as in the previous task, in another order.
- [`Comparable.lexicographic`][ref-base-lexicographic] tries several comparison functions in order.

## 6. Predict the winner

- There are three possible results, for a positive number, a negative number and 0.

[concept-comparison]: https://exercism.org/tracks/ocaml/concepts/comparison
[ref-base-int-compare]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html#val-compare
[ref-base-lexicographic]: https://ocaml.org/p/base/latest/doc/base/Base/Comparable/index.html#val-lexicographic
[ref-base-list-max-elt]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-max_elt
[ref-base-list-sort]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-sort
