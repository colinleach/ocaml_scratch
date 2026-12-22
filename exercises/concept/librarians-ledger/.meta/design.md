# Design

## Goal

Teach the `folds` concept: combining the elements of a list into one result.

## Learning objectives

- Use `List.fold`, and choose the start value.
- Use a tuple as the accumulator.
- Use `List.reduce` where there is no start value.
- Use `List.folding_map` to keep the result of each step.

## Out of scope

- `List.sum`, `List.fold_right` and `List.fold_result`, which only the concept's `about.md` covers.

## Concepts

- `folds`: `List.fold`, `List.reduce` and `List.folding_map`.

## Prerequisites

- `currying`: operators and partial applications as `~f`.
- `tuples` and `options`, up the chain.

## Notes for maintainers

- Adapted from `factor/librarians-ledger`.
  Tasks 1 and 3 are new, and `halve-until`, which is an unfold, was dropped.
- Factor asks for the lowest balance at each point.
  Here, `highest_balance` returns one number, which needs a tuple as the accumulator, and is what matters to a library.
