# Design

## Goal

Teach the `arrays` concept: a fixed number of values, which can be replaced.

## Learning objectives

- Get and replace an element by its position.
- Make an array.
- Use functions that return a new array, and functions that change the array.
- Find an element, and add up an array.
- Combine these operations in one function.

## Out of scope

- Loops, which have a concept of their own.
- Arrays of arrays, which only the concept's `about.md` covers.

## Concepts

- `arrays`: array literals, `.( )`, `<-`, and functions of the `Array` module.

## Prerequisites

- `references`: `unit`, and sharing a value that changes.
- `folds`: `Array.fold`, and functions as arguments.
- `tuples` and `options`, up the chain: the result of `Array.findi`.

## Notes for maintainers

- Adapted from the Scheme version of `julia/elyses-enchantments`, since Julia's tasks insert and remove cards, and an array in OCaml has a fixed length.
- Task 8 is new, and combines finding with changing, since the other tasks are nearly all one call.
- Each test that changes a stack makes its own.
