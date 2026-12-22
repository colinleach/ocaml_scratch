# Design

## Goal

Teach the `lists` concept: writing, building and matching lists.

## Learning objectives

- Write a list of values of the same type.
- Add an element at the front with `::`.
- Use functions of the `List` module, including one that returns an option.
- Match lists by their first elements and by their length.

## Out of scope

- Recursion over a list, `List.map` and the other functions that take a function, and folds, which have concepts of their own.
- `@`, which the introduction covers but no task needs.
- `List.mem` and `List.equal`, which only the concept's `about.md` covers.

## Concepts

- `lists`: list literals, `::`, `@`, basic functions, and list patterns.

## Prerequisites

- `options`: the result of `List.hd`.
- `pattern-matching`: patterns inside patterns, and or-patterns.

## Notes for maintainers

- `my_languages` is a value, so its placeholder is a wrong value, the empty list.
  The first task of `fsharp/tracks-on-tracks-on-tracks`, an empty list, was dropped, since its placeholder would have been hard to tell from the answer.
- Task 5 is new, to practise a function that returns an option.
