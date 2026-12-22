# Hints

## General

- The OCaml manual describes the [`match` expression][ref-manual-match] and every kind of [pattern][ref-manual-patterns].
- The [Pattern Matching concept][concept-pattern-matching] shows how to add a condition to a pattern.
- If the compiler warns that a `match` is not exhaustive, some value has no case.

## 1. Calculate the value of a card

- Several cards have the same value, and can [share a case][ref-manual-or-patterns].
- One pattern fits every card that you did not list.

## 2. Name a hand

- Two of the names belong to a single number, and the others to a range.
- A pattern for a range of numbers needs a name and a [guard][ref-manual-guards].
- The cases are tried in order, so a later guard does not need to repeat what an earlier one has ruled out.

## 3. Decide what to do in the first turn

- You already have functions that find the value of each card, and the name of the hand.
- Match the name of the hand, and use guards for the value of the dealer's card.
- When a guard is `false`, the next cases are tried, and one of them can have the same pattern.

[concept-pattern-matching]: https://exercism.org/tracks/ocaml/concepts/pattern-matching
[ref-manual-guards]: https://ocaml.org/manual/5.5/expr.html#sss:guards-in-pattern-matchings
[ref-manual-match]: https://ocaml.org/manual/5.5/expr.html#sss:expr-case
[ref-manual-or-patterns]: https://ocaml.org/manual/5.5/patterns.html#sss:pat-or
[ref-manual-patterns]: https://ocaml.org/manual/5.5/patterns.html
