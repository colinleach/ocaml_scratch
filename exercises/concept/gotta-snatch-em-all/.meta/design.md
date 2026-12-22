# Design

## Goal

Teach the `sets` concept: collections in which each element is there once.

## Learning objectives

- Make a set from a list, and turn it back into a sorted list.
- Check whether an element is in a set, and add or remove one.
- Combine two sets, or a whole list of them.
- Split a set into two.

## Out of scope

- `Set.map` and the comparison of sets, which only the concept's `about.md` covers.

## Concepts

- `sets`: `Set.of_list`, `Set.mem`, `Set.add`, `Set.remove`, `Set.inter`, `Set.diff`, `Set.union_list`, `Set.partition_tf` and `Set.to_list`.

## Prerequisites

- `maps`: `(module String)`, and collections that cannot be changed.
- `folds`, up the chain: combining a list of sets.

## Notes for maintainers

- Adapted from `elm/gotta-snatch-em-all`, with seven tasks in place of eight.
  Tasks 1 and 4 of the source are both in task 1 here.
- `trade_card` returns an option, where the source has a `bool` and a collection that may be impossible.
- `boring_cards` takes your own collection first, so that there is always something to start the fold with.
