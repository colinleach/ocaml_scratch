# Hints

## General

- The OCaml manual describes the [boolean operators][ref-manual-boolean-operators].
- A boolean expression already is `true` or `false`, so a function can return it directly.
- The [Booleans concept][concept-booleans] shows where `not` needs parentheses.

## 1. Check if a fast attack can be made

- The result is the opposite of the argument, and there is a [function][ref-base-not] for that.

## 2. Check if the group can be spied upon

- It is enough for one of the three to be awake, so look for the operator that needs only one side to be `true`.

## 3. Check if the prisoner can be signaled

- Two conditions must both hold, and one of them is that somebody is *not* awake.

## 4. Check if the prisoner can be freed

- There are two separate ways to free the prisoner: work out each one, then combine them.
- [Local definitions][ref-ocaml-local] can give each of the two ways a name, which makes the result easier to read.

[concept-booleans]: https://exercism.org/tracks/ocaml/concepts/booleans
[ref-base-not]: https://ocaml.org/p/base/latest/doc/base/Base/index.html#val-not
[ref-manual-boolean-operators]: https://ocaml.org/manual/5.5/expr.html#sss:expr-boolean-operators
[ref-ocaml-local]: https://ocaml.org/docs/values-and-functions#local-definitions
