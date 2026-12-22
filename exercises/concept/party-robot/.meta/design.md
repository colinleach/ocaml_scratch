# Design

## Goal

Teach the `string-formatting` concept: building text with `Printf.sprintf`.

## Learning objectives

- Use `%s`, `%d` and `%f` in a format string, with arguments in the same order.
- Set a width, to the left or to the right, and fill it with zeros.
- Set the number of digits after the decimal point.
- Put line breaks in a string.

## Out of scope

- `%x`, `%e`, `%S`, `%*d` and `%+d`, `Printf.failwithf` and printing, which only the concept's `about.md` covers.

## Concepts

- `string-formatting`: format strings, conversions, width and precision.

## Prerequisites

- `strings`: string literals and `^`.

## Notes for maintainers

- Task 3 is not in `go/party-robot`; it was added to practise a width without zeros.
- The tests of task 3 use only ASCII names, since the width counts bytes.
- A solution that uses `^` for tasks 1 and 2 passes, as the tests cannot tell.
