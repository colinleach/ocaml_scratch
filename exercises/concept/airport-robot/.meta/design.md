# Design

## Goal

Teach the `module-types` concept: signatures with a name, which many modules can satisfy.

## Learning objectives

- Write modules that satisfy a module type.
- Write a function that takes any module of one type.
- Go through a list of modules.
- Use a module type that includes another.

## Out of scope

- `with type`, and modules with a type that appears in other arguments, which only the concept's `about.md` covers.

## Concepts

- `module-types`: `module type`, `include` in a signature, and `(module ...)` as a parameter and an argument.

## Prerequisites

- `abstract-types`, and `modules` up the chain: signatures.
- `higher-order-functions`, up the chain: `List.map`.

## Notes for maintainers

- Adapted from `go/airport-robot`, where the student defines the interface.
  Here the module types are given, since nothing compiles until the `.ml` and the `.mli` agree.
- Task 4 comes from the Ballerina version, and tasks 5 and 6 are new.
- The tests of tasks 1, 4 and 6 define modules of their own, so they do not depend on the student's modules.
