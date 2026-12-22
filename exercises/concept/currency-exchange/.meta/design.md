# Design

## Goal

Teach the `numbers` concept: the types `int` and `float`, their separate operators, and converting between them.

## Learning objectives

- Tell an `int` from a `float`, in literals and in types.
- Use the right operators for each type.
- Know that `/` on `int` values discards the fractional part.
- Convert between the types with `Float.of_int` and `Int.of_float`.
- Call a function from a module.

## Out of scope

- Comparisons and `if`, which belong to the `conditionals` concept.
- `%`, which the introduction mentions but no task needs, and `Int.rem`, `**`, overflow, infinity and NaN, which only the concept's `about.md` covers.

## Concepts

- `numbers`: `int` and `float`, their operators, conversions, and rounding.

## Prerequisites

- `booleans`: not used, but it comes first, so that the start of the syllabus is a single line.
- `basics`: functions, local definitions and `int` arithmetic.

## Notes for maintainers

- The exercise must not need any comparison or branching, since `conditionals` comes next.
- The tests compare `float` results with a tolerance of 1e-9.
- Amounts in the tests for tasks 4 to 6 stay away from whole multiples that depend on a rounding error.
