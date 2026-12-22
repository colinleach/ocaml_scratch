# Design

## Goal

Teach the `variants` concept: types whose values are a list of constructors, with or without data.

## Learning objectives

- Read a variant type definition.
- Match on constructors, and name their data.
- Match on a constructor inside another.
- Return a constructor, with and without data.
- Cover every constructor, with the compiler's help.

## Out of scope

- Defining a type: the types are given, since nothing compiles until the `.ml` and the `.mli` agree.
  The introduction shows how it is done.
- Recursive variants and type parameters, which have concepts of their own.
- Comparing variants with a function of one's own.

## Concepts

- `variants`: type definitions, constructors, and matching them.

## Prerequisites

- `pattern-matching`: `match`, or-patterns, guards and `_`.
- `strings`: joining strings, and `Int.to_string`.

## Notes for maintainers

- Four of the five tasks of `fsharp/valentines-day` define types.
  Only rating the activity is left of them, and tasks 1, 3 and 4 are new.
- The tests print constructors with functions of their own, so that a failure shows both values.
