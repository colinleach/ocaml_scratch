# Design

## Goal

Teach the `options` concept: values that may be missing.

## Learning objectives

- Take an option apart with `match`, and return `Some` or `None`.
- Deal with two options in one function.
- Turn text into a number with `Int.of_string_opt` and `Float.of_string_opt`.
- Apply a function to the content of an option with `Option.map`.
- Replace `None` with a default, with `Option.value`.

## Out of scope

- Matching two options at once as a tuple, which belongs to the `tuples` concept.
- Anonymous functions, which belong to the `higher-order-functions` concept: `Option.map` is given a named function.
- `Option.bind`, `Option.value_map` and `Option.value_exn`, which only the concept's `about.md` covers.

## Concepts

- `options`: `Some` and `None`, matching them, `Option.map` and `Option.value`.

## Prerequisites

- `pattern-matching`: `match` and guards.

## Notes for maintainers

- `swift/pizza-slices` has two tasks.
  Here, reading the strings is a task of its own, the comparison takes sizes rather than four strings, and rounding was added to practise `Option.map`.
  It comes first because it is the easiest: it needs only one option.
- `Float.of_string_opt "nan"` is `Some nan`, for which the exemplar returns `None`, since `nan >= 0.` is `false`.
  The instructions do not mention this.
- The strings in the tests avoid forms that OCaml accepts and a student may not expect, such as `"0x10"` and `"nan"`.
