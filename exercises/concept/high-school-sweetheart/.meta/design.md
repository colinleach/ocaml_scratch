# Design

## Goal

Teach the `pipelines` concept: passing a value through several functions with `|>`.

## Learning objectives

- Read and write a pipeline.
- Use partially applied functions and anonymous functions as steps.
- Build functions from smaller ones.

## Out of scope

- `@@`, which only the concept's `about.md` covers.
- Steps that can fail, which belong to the `binding-operators` concept.

## Concepts

- `pipelines`: `|>`, and functions that work as steps.

## Prerequisites

- `currying`: partial application.
- `string-formatting`: `Printf.sprintf` for the heart.

## Notes for maintainers

- The tests cannot check that a solution uses `|>`.
- The heart has no new line at its start and end, where `gleam/high-school-sweetheart` has both, since the examples are easier to describe without them.
