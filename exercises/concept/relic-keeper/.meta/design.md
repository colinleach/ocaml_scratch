# Design

## Goal

Teach the `functors` concept: modules that are made from other modules.

## Learning objectives

- Write modules that satisfy the module type which a functor needs.
- Write the functions of a functor, using only what its parameter offers.
- Apply a functor.

## Out of scope

- Writing the signature of a functor, which is given in the `.mli` file.
- `Comparable.Make` and first-class modules, which only the concept's `about.md` covers.

## Concepts

- `functors`: defining and applying a functor, and sharing constraints.

## Prerequisites

- `module-types`: module types as requirements.
- `folds`: adding up a list, and `List.reduce`.

## Notes for maintainers

- Adapted from `lean/relic-keeper`, where a type class has the place of the module type.
  Task 6 is new.
- The tests of tasks 3 to 5 use a kind of relic of their own, so they do not depend on the student's modules, and show that the functor works for any module.
- `maps` is not up the chain, so the introduction does not mention `(module String)`.
