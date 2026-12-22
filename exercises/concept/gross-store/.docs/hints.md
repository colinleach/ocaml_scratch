# Hints

## General

- The functions for hash tables are in the module [`Hashtbl`][ref-base-hashtbl].
- The [Hash Tables concept][concept-hash-tables] shows how to change a table.

## 1. Store the units

- There is a function that makes a hash table [from a list of tuples][ref-base-hashtbl-of-alist-exn].

## 2. Start a new bill

- The function needs a parameter, `()`, or all customers would share the same bill.

## 3. Add an item

- First look up the unit, which gives an option.
- The new number of pieces [depends on the old one][ref-base-hashtbl-update].
- Changing the table gives `()`, so there is one more thing to do in that branch.

## 4. Remove an item

- There are two things to look up, one in each table.
- Matching a tuple of both, as in the [Tuples concept][concept-tuples], keeps the cases short.
- No pieces left and some pieces left are two different cases.

## 5. Look up the quantity

- The [Options concept][concept-options] shows how to replace `None` with a default.

## 6. Print the bill

- A hash table can be turned into a list of tuples, which is in no particular order.
- The [Comparison concept][concept-comparison] shows how to sort a list.
- Sort by the names of the items, before you make the lines.

[concept-comparison]: https://exercism.org/tracks/ocaml/concepts/comparison
[concept-hash-tables]: https://exercism.org/tracks/ocaml/concepts/hash-tables
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-hashtbl]: https://ocaml.org/p/base/latest/doc/base/Base/Hashtbl/index.html
[ref-base-hashtbl-of-alist-exn]: https://ocaml.org/p/base/latest/doc/base/Base/Hashtbl/index.html#val-of_alist_exn
[ref-base-hashtbl-update]: https://ocaml.org/p/base/latest/doc/base/Base/Hashtbl/index.html#val-update
