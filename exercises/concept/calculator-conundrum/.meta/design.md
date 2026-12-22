# Design

## Goal

Teach the `exceptions` concept: raising and handling exceptions.

## Learning objectives

- Raise `Failure` with `failwith`, and an exception of one's own with `raise`.
- Handle one exception, and let the others go on.
- Turn exceptions into a result.
- Know when an exception is the right choice.

## Out of scope

- Defining an exception: the exceptions are given, since nothing compiles until the `.ml` and the `.mli` agree.
- `Result.try_with`, `Exn.to_string` and `Exn.protect`, which only the concept's `about.md` covers.

## Concepts

- `exceptions`: `raise`, `failwith`, `try ... with`, and `match` with an exception.

## Prerequisites

- `results`: the result of task 4.
- `string-formatting`: showing a calculation.

## Notes for maintainers

- The `test` wrapper lists the two exceptions of this exercise, besides the usual ones, since one that escapes would discard all the results.
- In `csharp/calculator-conundrum`, all three tasks change one method.
  Here, tasks 2 and 3 split it into two functions, and tasks 1 and 4 are new.
- C#'s exception for `null` was dropped.
