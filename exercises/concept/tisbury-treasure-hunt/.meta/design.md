# Design

## Goal

Teach the `tuples` concept: keeping a fixed number of values together, and taking them apart.

## Learning objectives

- Read the type of a tuple, including one with a tuple inside it.
- Take a tuple apart with a pattern, in a parameter or in a `let`.
- Return a tuple from a function.
- Compare two tuples part by part.
- Match a tuple, with constants and `_` for its parts.

## Out of scope

- Records, lists and options.
- `match a, b with` on two separate values, which the introduction mentions but no task needs.

## Concepts

- `tuples`: tuple values and types, tuple patterns, `fst` and `snd`.

## Prerequisites

- `pattern-matching`: patterns and `_`.
- `strings`: taking a string apart, and `String.equal`.

## Notes for maintainers

- Coordinates are one-character strings, as on the Ballerina track, not the `int * char` of `fsharp/tisbury-treasure-hunt`, since `chars` comes later.
- `combine_entries` returns empty strings when the coordinates differ, as in F#.
  An option would be better OCaml, but `options` is not a prerequisite.
- Task 5 is new, to practise matching a tuple.
