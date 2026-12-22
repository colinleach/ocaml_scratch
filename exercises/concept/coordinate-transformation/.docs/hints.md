# Hints

## General

- The CS3110 textbook has a chapter about [currying][ref-cs3110-currying].
- The [Currying concept][concept-currying] shows two ways to write a function that returns a function.
- The types in the `.mli` file are written without the parentheses that currying puts around the last part.

## 1. Move a point

- You can return a `fun`, or simply add one more parameter for the point.
- The [Tuples concept][concept-tuples] shows how a tuple pattern can take the place of a parameter.

## 2. Scale a point

- This has the same shape as the previous task.

## 3. Transform a shape

- One of the [functions for lists][ref-base-list-map] applies a function to every element.
- With a labelled argument, it can be partially applied.

## 4. Combine two transformations

- The result of the first transformation is the argument of the second.
- Look at the order carefully: `g (f x)` calls `f` first.

## 5. Stay on the canvas

- Find the new point first, and take it apart to look at its coordinates.
- Four conditions have to be true for a point to be on the canvas.

[concept-currying]: https://exercism.org/tracks/ocaml/concepts/currying
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-list-map]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-map
[ref-cs3110-currying]: https://cs3110.github.io/textbook/chapters/hop/currying.html
