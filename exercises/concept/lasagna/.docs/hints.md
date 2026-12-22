# Hints

## General

- The OCaml website has a tutorial about [values and functions][ref-ocaml-functions].
- The [Basics concept][concept-basics] shows how to define a value and a function, and how one function can use a name defined above it.
- A function has no `return`: the value of its body is its result.
- The `.mli` file shows the type of each value that you have to define.

## 1. Define the expected oven time in minutes

- The name is already defined, but with the wrong [value][ref-ocaml-global].

## 2. Calculate the remaining oven time in minutes

- Give the [function's parameter][ref-ocaml-defining] a name in place of the `_`.
- [Subtract][ref-manual-operators] the time already spent from the expected time.
- You can use the name from task 1, rather than writing the same number again.

## 3. Calculate the preparation time in minutes

- Every layer takes the same time, so [multiply][ref-manual-operators].
- A [local definition][ref-ocaml-local] can say what the number 2 means, but you do not need one.

## 4. Calculate the total working time in minutes

- The total has two parts, which you [add][ref-manual-operators] together.
- You already have a function that works out one of the parts.
- [Calling a function][ref-ocaml-applying] comes before any operator, so a call needs no parentheses around it here.

[concept-basics]: https://exercism.org/tracks/ocaml/concepts/basics
[ref-manual-operators]: https://ocaml.org/manual/5.5/expr.html#ss:expr-operators
[ref-ocaml-applying]: https://ocaml.org/docs/values-and-functions#applying-functions
[ref-ocaml-defining]: https://ocaml.org/docs/values-and-functions#defining-global-functions
[ref-ocaml-functions]: https://ocaml.org/docs/values-and-functions
[ref-ocaml-global]: https://ocaml.org/docs/values-and-functions#global-definitions
[ref-ocaml-local]: https://ocaml.org/docs/values-and-functions#local-definitions
