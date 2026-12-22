# Design

## Goal

Teach the `binding-operators` concept: chains of steps that can fail.

## Learning objectives

- Define `let*` with `Result.bind`.
- Join several steps with `let*`, so that the first error stops the chain.
- Tell a step that can fail from one that cannot, and use `let*` or `let`.
- End a chain with `Ok`.

## Out of scope

- `let+`, `>>=`, `>>|` and `ppx_let`, which only the concept's `about.md` covers.
- `let*` for options.

## Concepts

- `binding-operators`: `Result.bind`, and `let*`.

## Prerequisites

- `results`: `Ok` and `Error`.
- `records`: the game.

## Notes for maintainers

- `gleam/go` and `elm/go` have a single task, `apply_rules`, which is task 5 here.
  Tasks 1 to 4 lead up to it.
- `let*` is in the `.mli` file, so that the tests can check it.
  Its stub calls `failwith` when `let*` is used, not when it is defined.
- A test makes a later rule depend on the change of an earlier one, to check that the game is passed on.
