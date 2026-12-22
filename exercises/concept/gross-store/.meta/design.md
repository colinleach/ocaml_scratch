# Design

## Goal

Teach the `hash-tables` concept: finding values by a key in a table that can be changed.

## Learning objectives

- Make a hash table, empty or from a list.
- Look up, set, update and remove a key.
- Write functions that change a table and report whether they did.
- Sort what comes out of a table, which has no order.

## Out of scope

- `Hashtbl.find_or_add` and memoization, which only the concept's `about.md` covers.
- Hash functions for one's own types.

## Concepts

- `hash-tables`: `Hashtbl.create`, `Hashtbl.of_alist_exn`, `Hashtbl.find`, `Hashtbl.set`, `Hashtbl.update`, `Hashtbl.remove` and `Hashtbl.to_alist`.

## Prerequisites

- `maps`: keys and values, and `Map.update`.
- `references`: `unit`, and sharing a value that changes.
- `comparison`: sorting.

## Notes for maintainers

- Adapted from `go/gross-store`.
  The functions use the student's own `units`, so task 1 has to be right before tasks 3 and 4 can pass.
- `get_quantity` returns 0 for an item that is not there, where Go returns a second value, and task 6 is new.
- The stub's `units` is an empty table and not `failwith`, which would stop the whole test run.
- The tests compare tables as sorted lists.
