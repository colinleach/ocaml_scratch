# Design

## Goal

Teach the `abstract-types` concept: types whose definition only their own module knows.

## Learning objectives

- Choose a definition for a type that is abstract in the interface file.
- Offer only checked ways to make a value, so that a rule always holds.
- Write the functions through which others use the type.

## Out of scope

- `private` types and phantom types, which only the concept's `about.md` covers.

## Concepts

- `abstract-types`: `type t` in a signature, and invariants.

## Prerequisites

- `modules`: signatures, and `.mli` files.
- `type-parameters`: the type `'a chest`.

## Notes for maintainers

- Adapted from `elm/secure-treasure-chest`, whose functions are tasks 1 to 3.
  Tasks 4 and 5 are new.
- The stub defines both types as `unit`, so that it can be compiled.
- The tests can only use the functions, since the types are abstract.
  So nearly every test needs `create_password` and `create_chest`, and task 2 can only check that a chest can be made.
