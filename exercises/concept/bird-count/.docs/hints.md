# Hints

## General

- The OCaml website has a page about [recursion][ref-ocaml-recursion].
- The [Recursion concept][concept-recursion] shows the shape of a function that goes through a list.
- If the tests take too long, or report a "Stack overflow", look for a base case that is missing or never reached.

## 1. Check how many birds visited today

- A [function][ref-base-list-hd] in the module `List` returns the first element as an option.
- You can also use the patterns from the [Lists concept][concept-lists].

## 2. Increment today's count

- Match the empty list and a list with a first element separately.
- `::` puts a new first element in front of the rest.

## 3. Check if there was a day with no birds

- Think about what the answer is for an empty list.
- As soon as you find a day with no birds, you know the answer.
- Otherwise, the answer depends on the rest of the list.

## 4. Calculate the total number of birds

- The base case is the total of an empty list.
- If you knew the total of the rest of the list, what would you do with the first count?

## 5. Count the busy days

- This needs a case for a busy day, and one for a day that is not busy.
- In both cases, the rest of the list still has to be counted.

## 6. Fix the counts

- The result is a list, so the base case gives a list too.
- Each step puts one fixed count in front of the fixed rest.

[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-recursion]: https://exercism.org/tracks/ocaml/concepts/recursion
[ref-base-list-hd]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html#val-hd
[ref-ocaml-recursion]: https://ocaml.org/docs/loops-recursion#recursion
