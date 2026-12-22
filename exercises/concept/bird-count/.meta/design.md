# Design

## Goal

Teach the `recursion` concept: functions that call themselves, especially over lists.

## Learning objectives

- Define a recursive function with `let rec`.
- Choose a base case.
- Go through a list with `[]` and `first :: rest`.
- Stop before the end of the list.
- Build a list with a recursive function.

## Out of scope

- Tail recursion and accumulators, which belong to the `tail-recursion` concept.
- `List.map`, `List.count`, `List.exists` and folds, which would solve tasks 3 to 6 without recursion.
  The tests cannot prevent them.

## Concepts

- `recursion`: `let rec`, base cases and recursive cases, over lists.

## Prerequisites

- `lists`: list patterns, `::` and `List.hd`.

## Notes for maintainers

- Task 6 comes from `scheme/bird-count`; the others are those of `elixir/bird-count`.
- `today` returns an option, where Elixir returns `nil`.
