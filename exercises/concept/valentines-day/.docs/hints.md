# Hints

## General

- The OCaml website has a section about [variants][ref-ocaml-variants].
- The [Variants concept][concept-variants] shows how to match a constructor and use its data.
- If the compiler warns that a `match` is not exhaustive, it names a constructor that has no case.

## 1. Answer your partner

- Each constructor needs a case of its own, with a string as the result.

## 2. Rate an activity

- The result is a constructor, not a string.
- The pattern for a movie or a restaurant can say which genre or cuisine it means.
- For a walk, name the distance, and use guards, as in the [Pattern Matching concept][concept-pattern-matching].

## 3. Describe an activity

- OCaml cannot turn a constructor into a string by itself.
- A function of its own that gives the name of a genre keeps the main one short, and the same goes for a cuisine.
- The distance is an `int`, which has to be [converted][ref-base-int-to-string] before it can be joined to a string.

## 4. Suggest something else

- The result is an activity, so some of the results need data.
- Where the data of the argument does not matter, skip it.
- Data that is more than a name or a number needs parentheses.

[concept-pattern-matching]: https://exercism.org/tracks/ocaml/concepts/pattern-matching
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
[ref-base-int-to-string]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html#val-to_string
[ref-ocaml-variants]: https://ocaml.org/docs/basic-data-types#variants
