# Design

## Goal

Teach the `pattern-matching` concept: choosing a result with `match`.

## Learning objectives

- Match a value against constants, including strings.
- Let several constants share a case with `|`.
- Catch everything else with `_`.
- Bind a name in a pattern, and add a condition with `when`.
- Put the cases in an order that keeps each one simple.
- Cover every case.

## Out of scope

- Matching on two values at once, which belongs to the `tuples` concept.
- Taking data apart with patterns, which the concepts for each kind of data cover.
- A `match` inside a `match`, which only the concept's `about.md` covers.

## Concepts

- `pattern-matching`: `match`, constants, or-patterns, names, guards, `_` and `function`.

## Prerequisites

- `strings`: the cards and results are strings.
- `conditionals`: the comparisons in guards.

## Notes for maintainers

- `r/blackjack` has two tasks.
  Naming the hand was added between them, to practise guards on their own, and to make the last task a `match` on a small set of names.
- `card_value` was `parse_card` in the source.
- A solution that uses `if` throughout passes, as the tests cannot tell.
