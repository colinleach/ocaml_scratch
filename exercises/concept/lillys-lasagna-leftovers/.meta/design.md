# Design

## Goal

Teach the `optional-arguments` concept: arguments that the caller may leave out.

## Learning objectives

- Define an optional argument with a default value.
- Define an optional argument without a default value, and match the option.
- Use `()` as the last parameter where there is no other positional one.
- Pass an option on with `?name`.

## Out of scope

- Functions with optional arguments as arguments of other functions, which only the concept's `about.md` covers.

## Concepts

- `optional-arguments`: `?(name = value)` and `?name` in definitions, and `~name` and `?name` in calls.

## Prerequisites

- `labelled-arguments`: labels in definitions, calls and types.
- `variants` and `options`, up the chain.

## Notes for maintainers

- Adapted from `common-lisp/lillys-lasagna-leftovers`.
  Lisp's rest parameter became a list with an optional time per layer, its keyword parameters became labels, and its keywords became the type `style`.
- Lisp's task 3, where `nil` gives 0, was dropped, since it depends on telling a missing argument from `nil`.
  Task 3 here is new, to practise `?style` in a call.
- Task 5 returns strings, where Lisp returns either a number or a keyword.
