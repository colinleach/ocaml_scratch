# Design

## Goal

Teach the `results` concept: values that are either an answer or an error.

## Learning objectives

- Return `Ok` or `Error`.
- Use a variant as the type of the error.
- Match a result.
- Change one side of a result with `Result.map` and `Result.map_error`.

## Out of scope

- `Result.bind` and `let*`, which belong to the `binding-operators` concept.
- `Or_error.t`, which only the concept's `about.md` covers.
- Reporting several broken rules at once.

## Concepts

- `results`: the type `Result.t`, matching it, `Result.map` and `Result.map_error`.

## Prerequisites

- `variants`: the type `rule`.
- `chars`: `String.exists` with functions from `Char`.

## Notes for maintainers

- `fsharp/password-checker` has two tasks, `checkPassword` and `getStatusMessage`.
  Tasks 1, 3 and 4 are new, and task 5 takes a password rather than a result.
- F# does not say what happens if a password breaks several rules.
  Here it is the first rule in the list, and one test checks it.
