# Hints

## General

- The OCaml website has a section about [tuples][ref-ocaml-tuples].
- The [Tuples concept][concept-tuples] shows how to give names to the parts of a tuple.
- The types in the `.mli` file show the shape of each tuple.

## 1. Extract a coordinate

- An entry in Azara's list has two parts, and you need the second.
- Use a pattern in place of the parameter, or a [function for pairs][ref-base-snd].

## 2. Convert a coordinate

- The [Strings concept][concept-strings] shows how to take the start of a string, and how to take what is left.
- Commas between the parts make a tuple.

## 3. Compare two entries

- Bring both coordinates into the same format first, with the functions you have already written.
- An entry in Rui's list has a tuple inside it, and a [pattern][ref-manual-tuple-patterns] can have the same shape.
- `=` is only for integers, so compare the strings with a function.

## 4. Combine two entries

- You already have a function that tells whether the coordinates are the same.
- The coordinate in the result has Azara's format, so you do not need to build it from Rui's.

## 5. Follow a clue

- Match the tuple, and use `_` for a part that can be anything.
- The cases are tried in order, so think about which one has to come first.

[concept-strings]: https://exercism.org/tracks/ocaml/concepts/strings
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-snd]: https://ocaml.org/p/base/latest/doc/base/Base/index.html#val-snd
[ref-manual-tuple-patterns]: https://ocaml.org/manual/5.5/patterns.html#sss:pat-tuple
[ref-ocaml-tuples]: https://ocaml.org/docs/basic-data-types#tuples
