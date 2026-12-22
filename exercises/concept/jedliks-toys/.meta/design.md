# Design

## Goal

Teach the `mutable-fields` concept: records whose fields can change.

## Learning objectives

- Tell a mutable field from one that cannot change.
- Change a field with `<-`.
- Write a function that changes a record and returns `unit`.
- Calculate something from a record without changing it.

## Out of scope

- Defining a type: the type is given, since nothing compiles until the `.ml` and the `.mli` agree.
- References as records, which only the concept's `about.md` covers.

## Concepts

- `mutable-fields`: `mutable`, `<-`, and changing or copying a record.

## Prerequisites

- `references`: `unit`, `;`, `begin ... end`, and sharing a value that changes.
- `records`: defining a record and reading its fields.

## Notes for maintainers

- In `go/jedliks-toys`, making a new car is given, and was the task of an earlier exercise.
  Here it is task 1, and task 6 is new.
- Each test makes its own cars, since a car shared by several tests would keep its changes.
