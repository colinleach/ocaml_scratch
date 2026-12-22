# Hints

## General

- The functions for sets are in the module [`Set`][ref-base-set].
- The [Sets concept][concept-sets] shows how to make sets, and how to combine them.

## 1. Start a collection

- There is a [function][ref-base-set-of-list] that turns a list into a set.
- It has to know how to compare the cards.

## 2. Grow the collection

- [`Set.mem`][ref-base-set-mem] tells you if the card is there, but you need the opposite.
- It does no harm to add a card that is there already.

## 3. Start trading

- There are two conditions, and both have to be true.
- The new collection has one card less, and another one more.

## 4. Count the cards that they do not have

- Which way of combining two sets leaves only what is in the first?

## 5. Find the cards that everybody has

- [`Set.inter`][ref-base-set-inter] finds what two collections have in common.
- To do this for a whole list, use a fold, as in the [Folds concept][concept-folds].
- Your own collection is a good value to start with.
- A set can be turned into a list, which is in alphabetical order.

## 6. Count all the cards

- One of the functions for sets [combines a whole list][ref-base-set-union-list] of them.

## 7. Split off the shiny cards

- Use the function that [splits a set][ref-base-set-partition-tf] into two.
- A function in the [`String` module][ref-base-string-is-prefix] checks how a string starts.

[concept-folds]: https://exercism.org/tracks/ocaml/concepts/folds
[concept-sets]: https://exercism.org/tracks/ocaml/concepts/sets
[ref-base-set]: https://ocaml.org/p/base/latest/doc/base/Base/Set/index.html
[ref-base-set-inter]: https://ocaml.org/p/base/latest/doc/base/Base/Set/index.html#val-inter
[ref-base-set-mem]: https://ocaml.org/p/base/latest/doc/base/Base/Set/index.html#val-mem
[ref-base-set-of-list]: https://ocaml.org/p/base/latest/doc/base/Base/Set/index.html#val-of_list
[ref-base-set-partition-tf]: https://ocaml.org/p/base/latest/doc/base/Base/Set/index.html#val-partition_tf
[ref-base-set-union-list]: https://ocaml.org/p/base/latest/doc/base/Base/Set/index.html#val-union_list
[ref-base-string-is-prefix]: https://ocaml.org/p/base/latest/doc/base/Base/String/index.html#val-is_prefix
