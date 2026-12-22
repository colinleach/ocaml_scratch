# Design

## Goal

Teach the `sequences` concept: elements that are calculated only when they are needed.

## Learning objectives

- Build an infinite sequence with `Sequence.unfold`, with a tuple as the state.
- Take a part of an infinite sequence.
- Filter an infinite sequence.

## Out of scope

- `lazy` values and `Sequence.memoize`, which only the concept's `about.md` covers.

## Concepts

- `sequences`: `Sequence.unfold`, `Sequence.take`, `Sequence.take_while`, `Sequence.nth_exn`, `Sequence.filter` and `Sequence.to_list`.

## Prerequisites

- `higher-order-functions`: anonymous functions as arguments.
- `tuples`: the state of `Sequence.unfold`.

## Notes for maintainers

- `elixir/lucas-numbers` has a single function, and starts with catching bad arguments.
  Only its story is used here, and all the tasks are new.
- The limit in task 4 is at least 3, since the sequence starts with 2 and 1, and only grows after that.
- A solution that asks for all the elements of an infinite sequence runs until the test runner stops it.
