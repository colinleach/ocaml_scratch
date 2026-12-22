# Hints

## General

- The functions for options are in the module [`Option`][ref-base-option].
- The [Options concept][concept-options] shows how to look at two options.
- If an error message says that a value has type `float option` where a `float` was expected, you still have to deal with `None`.

## 1. Calculate the size of a slice

- A function of its own for the area, from a plain `float` and a plain `int`, keeps the arithmetic apart from the options.
- A pattern can have a [guard][ref-manual-guards], as the [Pattern Matching concept][concept-pattern-matching] shows.
- To compare two `float` values, use the operators from `Float`, as the [Conditionals concept][concept-conditionals] shows.

## 2. Read what a visitor typed

- The modules `Int` and `Float` each have a [function][ref-base-float-of-string-opt] that turns a string into an option.
- The results are just what your function from task 1 takes.

## 3. Round a size

- First write a function that turns a plain `float` into the nearest `int`.
- Then look for a function that [applies it][ref-base-option-map] to the content of an option.

## 4. Find the bigger slice

- You can match both options, or give a missing size a [default][ref-base-option-value].
- Think about which default would be smaller than every real size.

[concept-conditionals]: https://exercism.org/tracks/ocaml/concepts/conditionals
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-pattern-matching]: https://exercism.org/tracks/ocaml/concepts/pattern-matching
[ref-base-float-of-string-opt]: https://ocaml.org/p/base/latest/doc/base/Base/Float/index.html#val-of_string_opt
[ref-base-option]: https://ocaml.org/p/base/latest/doc/base/Base/Option/index.html
[ref-base-option-map]: https://ocaml.org/p/base/latest/doc/base/Base/Option/index.html#val-map
[ref-base-option-value]: https://ocaml.org/p/base/latest/doc/base/Base/Option/index.html#val-value
[ref-manual-guards]: https://ocaml.org/manual/5.5/expr.html#sss:guards-in-pattern-matchings
