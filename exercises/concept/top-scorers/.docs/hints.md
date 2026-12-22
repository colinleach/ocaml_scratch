# Hints

## General

- The functions for maps are in the module [`Map`][ref-base-map].
- The [Maps concept][concept-maps] shows how to make a map, and how to look things up.

## 1. Add a goal

- One [function][ref-base-map-update] finds the new value from the old one.
- What is the new value if there is no old one?

## 2. Count the goals

- Go through the list with a fold, as in the [Folds concept][concept-folds].
- The accumulator is a map, which is empty at first.
- The function from task 1 is just what the fold needs for each step.

## 3. Find the top scorers

- The name of the [function][ref-base-map-filter] is the same as for lists.

## 4. Format one player

- Looking up a player gives an option.
- The [Options concept][concept-options] shows how to replace `None` with a default.

## 5. Format all players

- A map can be turned into a list, which is already in the right order.
- Format each element of the list, and then [join them][ref-base-string-concat].

## 6. Combine two games

- One of the functions for maps [puts two maps together][ref-base-map-merge-skewed].
- Your part is to say what happens with a player who is in both.

[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-maps]: https://exercism.org/tracks/ocaml/concepts/maps
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[ref-base-map]: https://ocaml.org/p/base/latest/doc/base/Base/Map/index.html
[ref-base-map-filter]: https://ocaml.org/p/base/latest/doc/base/Base/Map/index.html#val-filter
[ref-base-map-merge-skewed]: https://ocaml.org/p/base/latest/doc/base/Base/Map/index.html#val-merge_skewed
[ref-base-map-update]: https://ocaml.org/p/base/latest/doc/base/Base/Map/index.html#val-update
[ref-base-string-concat]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-concat
