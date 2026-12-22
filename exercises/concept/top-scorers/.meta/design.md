# Design

## Goal

Teach the `maps` concept: finding values by a key.

## Learning objectives

- Make an empty map, and build a map with a fold.
- Look up a key, and deal with one that is not there.
- Update a value that depends on the old one.
- Filter a map, turn it into a list, and combine two maps.

## Out of scope

- One's own type as a key, which only the concept's `about.md` covers.
- `Map.change`, `Map.fold` and `Map.of_alist_multi`.

## Concepts

- `maps`: `Map.empty`, `Map.find`, `Map.update`, `Map.filter`, `Map.to_alist` and `Map.merge_skewed`.

## Prerequisites

- `folds`: building a map from a list.
- `options` and `tuples`, up the chain.

## Notes for maintainers

- Adapted from `elm/top-scorers`.
  Elm's first task has two functions, which are tasks 1 and 2 here, and resetting a player was dropped.
- The tests compare maps through `Map.to_alist`, since two equal maps can be built differently inside.
- The `.mli` file opens `Base`, since the type `goals` needs it.
