# Design

## Goal

Teach the `comparison` concept: comparing and sorting values of any type.

## Learning objectives

- Know what the result of a comparison function means.
- Write a comparison function that compares a key.
- Sort a list, and find its largest element.
- Reverse an order.
- Compare by more than one key.

## Out of scope

- `Comparable.lift`, `Ordering.t` and polymorphic comparison, which only the concept's `about.md` covers.
- Comparators for maps and sets.

## Concepts

- `comparison`: `compare` functions, `List.sort`, `List.max_elt` and `Comparable.lexicographic`.

## Prerequisites

- `records`: the cards.
- `higher-order-functions`: giving a function to `List.sort`.

## Notes for maintainers

- The first two tasks of `elm/blorkemon-cards` are a plain comparison of two integers.
  Here they became a comparison function, and the strongest card of a list.
- Elm's `Order` became an `int`, and the tests check only its sign.
- No test has two elements that compare as equal in a list to be sorted, so any sorting method will do.
