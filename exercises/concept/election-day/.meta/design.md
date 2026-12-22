# Design

## Goal

Teach the `references` concept: values that change.

## Learning objectives

- Make a reference with `ref`, read it with `!` and change it with `:=`.
- Change a reference that was given to a function.
- Put expressions one after another with `;`, and group them with `begin ... end`.
- Know what `unit` is.

## Out of scope

- Counters hidden in a closure, `ignore` and `phys_equal`, which only the concept's `about.md` covers.
- Mutable fields, which have a concept of their own.

## Concepts

- `references`: `ref`, `!`, `:=`, `;` and `unit`.

## Prerequisites

- `options`: a counter that may be missing.
- `tuples`: matching two values together.
- `strings`, up the chain.

## Notes for maintainers

- Go's nil pointer became `None`.
- Tasks 4 and 5 of `go/election-day` make and display a struct.
  Here, `display_result` takes the name and the counter.
- Go's last task changes a map, which is not up the chain, so tasks 4 and 6 here are new.
