# Design

## Goal

Teach the `currying` concept: functions that return functions, and partial application.

## Learning objectives

- Read a type such as `int -> int -> int * int -> int * int` as a function that returns a function.
- Write a function that returns a function, with `fun` or with one more parameter.
- Take a function as an argument, and return a new one that uses it.
- Apply a function partially.

## Out of scope

- `Fn.compose` and `Fn.flip`, and the value restriction, which only the concept's `about.md` covers.
- `|>`, which belongs to the `pipelines` concept.

## Concepts

- `currying`: one argument at a time, partial application, and operators as functions.

## Prerequisites

- `higher-order-functions`: function arguments and `fun`.
- `tuples`: points.

## Notes for maintainers

- Adapted from the Scheme version of `clojure/coordinate-transformation`.
  Points are tuples, and the canvas comes before the transformation in task 5, so that it can be filled in first.
- Task 3 is new, for the partial application of `List.map`.
- The tests of tasks 3 to 5 use transformations of their own, not those of tasks 1 and 2.
- The stubs of `translate` and `scale` have two parameters, so that they fail as soon as they are called with two.
