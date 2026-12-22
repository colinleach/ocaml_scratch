# Design

## Goal

Teach the `tail-recursion` concept: recursion that runs like a loop.

## Learning objectives

- Recognize a tail call.
- Carry a result in an accumulator.
- Define a local helper function with `let rec ... in`.
- Build a list with an accumulator, and put it in the right order.

## Out of scope

- The attributes `[@tailcall]` and `[@tail_mod_cons]`, which only the concept's `about.md` covers.
- Folds, which belong to the `folds` concept.

## Concepts

- `tail-recursion`: tail calls, accumulators and local helper functions.

## Prerequisites

- `recursion`: `let rec` and base cases.

## Notes for maintainers

- The tests cannot tell a tail-recursive solution from a plain recursive one, and OCaml 5's stack is too large for a test to overflow it in reasonable time.
- 33!! does not fit in a 63-bit `int`, so the largest limit in the tests is 15.
- Task 4 is new, to practise building a list with an accumulator.
