# Hints

## General

- The OCaml website has a page about [labelled and optional arguments][ref-ocaml-labels].
- The [Optional Arguments concept][concept-optional-arguments] shows both kinds of optional argument.
- In the stub, `?style:_` is an optional parameter without a name.
  Change it to one of the forms that the concept shows.

## 1. Calculate the preparation time

- This argument has a default value.
- The number of layers is the [length][ref-base-list-length] of the list.

## 2. Choose a cooking style

- With a default value, `style` is an ordinary value inside the function, not an option.
- Match the constructors, as in the [Variants concept][concept-variants].

## 3. Calculate the remaining time in the oven

- The function from task 2 knows how long each style takes, and what the default is.
- Without a default value, `style` is an option, which you can pass on as it is.

## 4. Split the leftovers

- Both optional arguments have a default value.

## 5. Describe the leftovers

- To find out if there is a weight, leave it without a default value, and match it.
- The defaults for the containers are in the function from task 4 already, so there is no need to repeat them.

[concept-optional-arguments]: https://exercism.org/tracks/ocaml/concepts/optional-arguments
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
[ref-base-list-length]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-length
[ref-ocaml-labels]: https://ocaml.org/docs/labels
