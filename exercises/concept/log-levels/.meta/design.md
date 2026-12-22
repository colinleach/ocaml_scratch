# Design

## Goal

Teach the `strings` concept: joining strings, taking them apart, and the functions of the `String` module.

## Learning objectives

- Join strings with `^`, and convert an `int` with `Int.to_string`.
- Pass a labelled argument to a library function.
- Find how a string starts, its length, and a part of it.
- Change a string to lower case.
- Compare strings with `String.equal`.

## Out of scope

- `String.index` and the other functions that return an option, which belong to the `options` concept.
- The type `char`, and `String.map` and other functions that take a function.
- `Printf.sprintf`, which belongs to the `string-formatting` concept.

## Concepts

- `strings`: string literals, `^`, and the functions of the `String` module.

## Prerequisites

- `conditionals`: choosing between the log levels.

## Notes for maintainers

- The log format is strict, with one space after the colon, as on the Scheme track, so that no searching or trimming is needed.
- `String.strip` is in the introduction, but no task needs it.
- Tasks 4 and 5 are not in `julia/log-levels`; they come from the Scheme version.
