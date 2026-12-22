# Hints

## General

- The module [`Random`][ref-base-random] has functions for random numbers.
- The [Randomness concept][concept-randomness] shows how to use them, and how to choose from a list.
- All but the last function take `()`.

## 1. Generate a random planet

- Put the classes into a list of characters.
- There is a [function][ref-base-list-random-element-exn] that chooses one element of a list.

## 2. Generate a random registry number

- Choose a function for which [both bounds are included][ref-base-random-int-incl].
- The number has to become a part of a string, as in the [Strings concept][concept-strings] or the [String Formatting concept][concept-string-formatting].

## 3. Generate a random stardate

- There is a function for [floats between two bounds][ref-base-random-float-range].

## 4. Generate a rounded stardate

- It is not necessary to round anything.
- How many different results are there, and how could an integer stand for each of them?

## 5. Pick some starships

- Think of a pack of cards: [shuffle it][ref-base-list-permute], and take the first few.

[concept-randomness]: https://exercism.org/tracks/ocaml/concepts/randomness
[concept-string-formatting]: https://exercism.org/tracks/ocaml/concepts/string-formatting
[concept-strings]: https://exercism.org/tracks/ocaml/concepts/strings
[ref-base-list-permute]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-permute
[ref-base-list-random-element-exn]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-random_element_exn
[ref-base-random]: https://ocaml.org/p/base/latest/doc/base/Base/Random/index.html
[ref-base-random-float-range]: https://ocaml.org/p/base/latest/doc/base/Base/Random/index.html#val-float_range
[ref-base-random-int-incl]: https://ocaml.org/p/base/latest/doc/base/Base/Random/index.html#val-int_incl
