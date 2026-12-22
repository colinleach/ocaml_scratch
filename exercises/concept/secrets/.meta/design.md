# Design

## Goal

Teach the `bitwise-operations` concept: reading and changing the individual bits of an `int`.

## Learning objectives

- Write a number in binary.
- Combine bits with `land`, `lor` and `lxor`, and turn them over with `lnot`.
- Shift bits with `lsl` and `lsr`.
- Use a mask to set, flip, clear or test chosen bits.

## Out of scope

- `asr`, hexadecimal and octal literals, and the functions of the `Int` module, which only the concept's `about.md` covers.

## Concepts

- `bitwise-operations`: binary literals, the bitwise operators, shifts and masks.

## Prerequisites

- `conditionals`: `<>` or `=`, for task 5.

## Notes for maintainers

- Task 5 is not in `julia/secrets`; it comes from the Scheme and Ballerina versions, and practises `1 lsl n`.
- An `int` has 63 bits, so shifts by 0 to 62 places are the only ones with a specified result.
- One test of task 1 shifts a negative value, which tells `lsr` from `asr`.
