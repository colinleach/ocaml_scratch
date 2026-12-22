# Design

## Goal

Teach the `chars` concept: single characters, and strings as sequences of them.

## Learning objectives

- Write a `char`, and tell it from a string.
- Use functions of the `Char` module.
- Match characters, including ranges.
- Apply a function to the characters of a string, with `String.map`, `String.filter` and `String.concat_map`.

## Out of scope

- Characters outside ASCII, which do not fit in a `char`.
- The numbers of characters, which only the concept's `about.md` covers.

## Concepts

- `chars`: the `char` type, the `Char` module, character patterns, and the functions of `String` that take a function.

## Prerequisites

- `higher-order-functions`: giving a function to another function.
- `strings`, up the chain: joining strings.

## Notes for maintainers

- In `julia/squeaky-clean`, five tasks extend one function, `transform`, for a single character.
  Here each task has a function of its own, so that each practises another function of `String`.
- Julia's Greek letters were replaced by a check for the allowed characters, and names become snake case rather than kebab case, since that is what OCaml uses.
