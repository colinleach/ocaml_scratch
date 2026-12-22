# Hints

## General

- The functions for lists are in the module [`List`][ref-base-list].
- The [Lists concept][concept-lists] shows how to write a list, and which patterns match it.

## 1. List the languages you know

- Look closely at what goes between the elements of a list.

## 2. Add a language

- There is an [operator][ref-cs3110-building-lists] that puts one element in front of a list.

## 3. Count the languages

- The number of elements in a list is its [length][ref-base-list-length].

## 4. Reverse the list

- There is a [function][ref-base-list-rev] that does exactly this.

## 5. Find the last language

- The [first element][ref-base-list-hd] of a list is easier to find than the last.
- Your function from the previous task can help.

## 6. Check if a list is exciting

- A [`match`][ref-cs3110-matching-lists] can have a case for each kind of exciting list.
- A string inside a list pattern matches only that string, and `_` matches any language.
- `x :: _` matches a list of any length, but `[x; y]` only one with two elements.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[ref-base-list]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html
[ref-base-list-hd]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-hd
[ref-base-list-length]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-length
[ref-base-list-rev]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-rev
[ref-cs3110-building-lists]: https://cs3110.github.io/textbook/chapters/data/lists.html#building-lists
[ref-cs3110-matching-lists]: https://cs3110.github.io/textbook/chapters/data/lists.html#pattern-matching-with-lists
