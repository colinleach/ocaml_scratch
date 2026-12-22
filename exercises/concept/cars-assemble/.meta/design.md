# Design

## Goal

Teach the `conditionals` concept: comparing numbers, and choosing a result with `if`.

## Learning objectives

- Compare `int` values with `=`, `<` and the other comparison operators.
- Use `if ... then ... else` as an expression.
- Choose between several cases with `else if`, in an order that keeps the conditions simple.
- Give every branch the same type.

## Out of scope

- `match`, which belongs to the `pattern-matching` concept.
- Comparing `float` values, which the introduction covers, but no task needs.
- `if` without `else`.

## Concepts

- `conditionals`: comparison operators, `if`, `else if` and `else`.

## Prerequisites

- `numbers`: `int` and `float` arithmetic, and converting between them.
- `booleans`: the type of a condition.

## Notes for maintainers

- The tests compare `float` results with a tolerance of 1e-9.
- No test uses a speed outside 0 to 10.
- Comparing `float` values stays in the introduction, because the error message for `<` on two of them does not explain the problem.
