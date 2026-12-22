# Design

## Goal

Teach the `modules` concept: keeping types and functions together under one name.

## Learning objectives

- Write functions inside a module, for its type `t`.
- Use the same names in two modules.
- Use types, functions and fields of a module from outside.
- Build a module on another one with `include`.

## Out of scope

- Hiding things in a signature, which belongs to `abstract-types`.
- Aliases and local opens, which only the concept's `about.md` covers.

## Concepts

- `modules`: `module ... = struct ... end`, names with a prefix, `include`, and files as modules.

## Prerequisites

- `records`: the types of the cars.
- `options` and `tuples`, up the chain.

## Notes for maintainers

- Only the story comes from `csharp/red-vs-blue-darwin-style`.
  Its tasks change code without changing what it does, which tests cannot check, so all the tasks here are new.
- The stub defines the modules and their types, since the tests cannot be compiled without them.
- `leader` cannot be compiled with `red.distance` and `blue.distance` alone, unless the parameters have a type: this is what task 5 is for.
