# Design

## Goal

Teach the `recursive-variants` concept: variant types that refer to themselves.

## Learning objectives

- Read the definition of a recursive type.
- Write a recursive function with a case for each constructor.
- Build a new value of a recursive type.

## Out of scope

- Defining a type: the type is given, since nothing compiles until the `.ml` and the `.mli` agree.
- Trees, which the introduction shows but no task needs.
- Mutually recursive types, and types with parameters.

## Concepts

- `recursive-variants`: recursive type definitions, and functions that follow them.

## Prerequisites

- `variants`: constructors with data, and matching them.
- `recursion`: `let rec`, and going through a list.

## Notes for maintainers

- The first task of `fsharp/pizza-pricing` defines the type, which is given here.
  Tasks 3 and 4 are new; task 4 builds a value, which nothing in F# does.
- The hints of the F# version suggest tail recursion for `orderPrice`; these do not, since `tail-recursion` is not a prerequisite.
