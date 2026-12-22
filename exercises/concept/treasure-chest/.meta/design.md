# Design

## Goal

Teach the `type-parameters` concept: types and functions that work for values of any type.

## Learning objectives

- Read a type with type variables.
- Write functions for a type with a parameter.
- Change the type parameter, with a function as an argument.
- Use two type parameters in one function.

## Out of scope

- Defining a type: the type is given, since nothing compiles until the `.ml` and the `.mli` agree.
- Weak type variables and `type a.`, which only the concept's `about.md` covers.

## Concepts

- `type-parameters`: type variables, polymorphic functions, and types with parameters.

## Prerequisites

- `records`: the type of the chest.
- `variants`: types with parameters in the introduction.
- `higher-order-functions`: a function as an argument, and `List.filter_map`.

## Notes for maintainers

- Adapted from `elm/treasure-chest`, whose tasks are tasks 2 and 3 here.
  Task 4 comes from `lean/sealed-chests`, and tasks 1, 5 and 6 are new.
- Each function is tested with treasures of at least two types, apart from task 5, where the two chests have different ones.
