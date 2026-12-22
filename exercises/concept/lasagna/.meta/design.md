# Design

## Goal

Teach the `basics` concept: enough OCaml to understand the files of an Exercism exercise, and to complete its functions.

## Learning objectives

- Define a value with `let`.
- Define a function with one or more parameters, whose body is an expression.
- Use `+`, `-` and `*` on `int` values.
- Use a value and call a function defined earlier in the file.
- Read a type such as `int -> int -> int`.
- Replace a `failwith` placeholder with working code.

## Out of scope

- Division and `%`, floating-point numbers and comparisons, which belong to the `numbers` and `conditionals` concepts.
- Booleans and conditionals.
- Strings, beyond the placeholder's message.
- Partial application, modules and exceptions, which the concept's `about.md` only mentions.

## Concepts

- `basics`: definitions, functions, `int` arithmetic, types, comments, and the exercise files.

## Prerequisites

There are no prerequisites.

## Notes for maintainers

- `expected_minutes_in_oven` is a value, not a function, so its placeholder is a wrong number: a `failwith` there would stop the whole test program.
- `let ... in` is taught, shown by the exemplar, and optional in every task.
- The expected oven time is 40 minutes, as on most tracks; `julia/lasagna` uses 60.
