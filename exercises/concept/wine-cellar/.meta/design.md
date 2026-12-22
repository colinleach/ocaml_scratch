# Design

## Goal

Teach the `labelled-arguments` concept: defining and calling functions with labels.

## Learning objectives

- Define a function with labelled parameters.
- Read labels in a function's type.
- Pass labelled arguments, with punning.
- Take a function as a labelled argument.

## Out of scope

- Optional arguments, which have a concept of their own.
- Functions whose own parameters have labels, given to other functions, which only the concept's `about.md` covers.

## Concepts

- `labelled-arguments`: `~name` in definitions and in calls, and labels in types.

## Prerequisites

- `records` and `variants`: the wines and their colors.
- `higher-order-functions`: `List.filter`, and a function as an argument.

## Notes for maintainers

- Tasks 1, 2 and 4 are those of `gleam/wine-cellar`.
  Task 3 is new, since two arguments of the same type show best what labels are for, and so is task 5.
- A wrong label, or a wrong order of the labels, does not match the `.mli` file, and is a compile error, so the stubs have the labels already.
