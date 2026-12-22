# Design

## Goal

Teach the `higher-order-functions` concept: functions as arguments, especially for the functions of the `List` module.

## Learning objectives

- Give a named function to another function.
- Write an anonymous function with `fun`.
- Choose between `List.map`, `List.filter`, `List.filter_map`, `List.for_all` and `List.count`.
- Use a name from outside an anonymous function in it.

## Out of scope

- Functions that return functions, and partial application, which belong to the `currying` concept.
- Folds, which have a concept of their own.
- `List.find` and `List.exists`, which the introduction covers but no task needs.

## Concepts

- `higher-order-functions`: function arguments, `fun`, closures, and the functions of `List` that take a function.

## Prerequisites

- `recursion`: the plans that these functions replace.
- `lists` and `options`, up the chain: `List.nth` and `Int.of_string_opt`.

## Notes for maintainers

- Adapted from the Scheme version of `julia/cheese-club`.
  Customers are plain lists of ratings, without names, since `tuples` and `records` are not prerequisites.
- Task 1 is new, for `List.filter_map`.
- Task 6 asks for the score of one cheese, which needs a closure; Scheme's `cheese-scores`, for all cheeses at once, is easier with a fold.
