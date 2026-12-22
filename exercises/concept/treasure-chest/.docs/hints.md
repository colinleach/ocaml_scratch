# Hints

## General

- The [Type Parameters concept][concept-type-parameters] explains what `'a` and `'b` mean.
- If the compiler says that values do not match, one of your functions works for fewer types than the `.mli` file promises.
  Look for a place that does something special with a treasure.

## 1. Make a chest

- Chests are records, which are made as in the [Records concept][concept-records].

## 2. Get the treasure

- Passwords are strings, so compare them with [`String.equal`][ref-base-string-equal].

## 3. Change the treasure

- The spell is a function, so call it with the treasure.
- Make a new record, with the old password.

## 4. Swap two treasures

- Make two new records, and put them into a tuple.
- The type tells you which chest comes first: the one whose treasure is now a `'b`.

## 5. Combine two chests

- First compare the passwords.
- The new treasure is a tuple.

## 6. Open many chests

- One of your other functions tries a password on a single chest, and returns an option.
- One of the [functions for lists][ref-base-list-filter-map] uses such a function, and leaves out every `None`.

[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[concept-type-parameters]: https://exercism.org/tracks/ocaml/concepts/type-parameters
[ref-base-list-filter-map]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-filter_map
[ref-base-string-equal]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-equal
