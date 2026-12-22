# Hints

## General

- The functions for arrays are in the module [`Array`][ref-base-array].
- The [Arrays concept][concept-arrays] shows how to get and replace elements.

## 1. Get a card

- The position goes in parentheses, after a dot.

## 2. Exchange a card

- `<-` replaces an element.
  On its left is what you would write to get the element.

## 3. Make a stack out of thin air

- One of the functions for arrays [makes a new one][ref-base-array-create] with the same value everywhere.

## 4. Enchant a stack

- The new stack has one card for [each card][ref-base-array-map] of the old one.

## 5. Swap the top and the bottom

- There is a [function][ref-base-array-swap] that exchanges the elements at two positions.
- The position of the last card depends on the length of the array.

## 6. Find a card

- One of the functions for arrays finds an element [together with its position][ref-base-array-findi].
- You need only one part of its result.

## 7. Add up a stack

- [`Array.fold`][ref-base-array-fold] works like the fold for lists, from the [Folds concept][concept-folds].
- What is the total before the first card?

## 8. Swap two cards by their values

- The function from task 6 finds each of the positions, as an option.
- You can match both options together, as in the [Tuples concept][concept-tuples].
- After the swap, `;` can go on to the result, as in the [References concept][concept-references].

[concept-arrays]: https://exercism.org/tracks/ocaml/concepts/arrays
[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-array]: https://ocaml.org/p/base/latest/doc/base/Base/Array/index.html
[ref-base-array-create]: https://ocaml.org/p/base/latest/doc/base/Base/Array/index.html#val-create
[ref-base-array-findi]: https://ocaml.org/p/base/latest/doc/base/Base/Array/index.html#val-findi
[ref-base-array-fold]: https://ocaml.org/p/base/latest/doc/base/Base/Array/index.html#val-fold
[ref-base-array-map]: https://ocaml.org/p/base/latest/doc/base/Base/Array/index.html#val-map
[ref-base-array-swap]: https://ocaml.org/p/base/latest/doc/base/Base/Array/index.html#val-swap
