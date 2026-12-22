# Design

## Goal

Teach the `randomness` concept: random numbers, and random choices from a list.

## Learning objectives

- Write functions that take `()`, so that each call makes a new value.
- Make random integers and floats between two bounds.
- Choose one element, or several different elements, of a list.

## Out of scope

- Seeds, which the introduction only mentions.

## Concepts

- `randomness`: `Random.int_incl`, `Random.float_range`, `List.random_element_exn` and `List.permute`.

## Prerequisites

- `lists`: lists, and `List.take`.
- `string-formatting`, and `strings` up the chain: a number in a string.

## Notes for maintainers

- Adapted from `julia/captains-log`, with the same five tasks.
- The tests call each function many times, and check that all the results are possible, and that the lowest and the highest possible one come out.
  The chance that a right solution fails is far less than one in a million.
