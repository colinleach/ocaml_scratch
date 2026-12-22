# Hints

## General

- The OCaml website has a section about [folds][ref-ocaml-folds].
- The [Folds concept][concept-folds] shows how to choose the accumulator.
- The function for `~f` takes the accumulator first, and the element second.

## 1. Calculate the balance

- The accumulator is the balance so far.
- What is the balance before the first entry?

## 2. Protect the balance

- Only the function for one step is different from the previous task.
- `Int.max` returns the larger of two integers.

## 3. Find the largest entry

- There is no good start value here, since all the entries can be negative.
- One of the [functions for lists][ref-base-list-reduce] starts with the first element, and returns an option.

## 4. Find the highest balance

- After each entry, you have to know two things to be able to go on.
- The accumulator can be a tuple, as in the example in the [Folds concept][concept-folds].
- At the end, only one of the two parts is the result.

## 5. Show the running balance

- The result has one element for each entry, so this is a mixture of a map and a fold.
- The function for one step returns a [tuple][concept-tuples]: the new accumulator, and the new element.

[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-list-reduce]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-reduce
[ref-ocaml-folds]: https://ocaml.org/docs/lists#folds
