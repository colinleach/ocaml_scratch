# Hints

## General

- The OCaml website has a section about [recursive variants][ref-ocaml-recursive-variants].
- The [Recursive Variants concept][concept-recursive-variants] shows functions with the same shape as their type.
- A function that calls itself needs `let rec`.

## 1. Calculate the price of a pizza

- Each constructor needs a case.
- For a pizza with an extra, you know the price of the extra, and the function itself can tell you the price of the pizza under it.

## 2. Calculate the price of an order

- This takes two steps: add up the prices of the pizzas, and find the fee.
- The [Recursion concept][concept-recursion] shows how to go through a list.
- If the recursive function added the fee too, it would add it more than once, so keep the steps in separate functions.
- The [patterns for lists][ref-cs3110-matching-lists] can tell a list of one or two elements from the others.

## 3. Count the extra toppings

- The three plain pizzas can share a case, since the result is the same for all of them.
- Extra sauce does not count, but there may be extra toppings under it.

## 4. Leave out the extra sauce

- The result for a pizza with extra sauce does not mention the sauce.
- There may be extra sauce under extra toppings, and more sauce under that.
- Extra toppings have to be put back, around the new pizza.

[concept-recursion]: https://exercism.org/tracks/ocaml/concepts/recursion
[concept-recursive-variants]: https://exercism.org/tracks/ocaml/concepts/recursive-variants
[ref-cs3110-matching-lists]: https://cs3110.github.io/textbook/chapters/data/lists.html#pattern-matching-with-lists
[ref-ocaml-recursive-variants]: https://ocaml.org/docs/basic-data-types#recursive-variants
