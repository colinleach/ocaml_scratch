# Hints

## General

- Real World OCaml has a chapter about [modules as values][ref-rwo-first-class-modules].
- The [Module Types concept][concept-module-types] shows how a function takes a module as an argument.

## 1. Say hello

- The parameter for the module gives it a name, which you can use inside the function.
- With this name and a dot, you get at the values and functions of the module.

## 2. Speak Italian

- The [Modules concept][concept-modules] shows what a module looks like.
- `language_name` is a value, not a function.

## 3. Speak Portuguese

- Letters such as `á` need no special treatment in a string.

## 4. Speak every language

- The new list has one text for [each element][ref-base-list-map] of the old one.
- You already have a function for a single language.

## 5. Speak polite German

- The module needs everything from `Greeter`, and one more function.

## 6. Meet and part

- A `Polite_greeter` has everything that a `Greeter` needs, so you can pass it on to your first function.
- Inside the function, turn the module back into a value with `(module ...)`.

[concept-module-types]: https://exercism.org/tracks/ocaml/concepts/module-types
[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
[ref-base-list-map]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-map
[ref-rwo-first-class-modules]: https://dev.realworldocaml.org/first-class-modules.html
