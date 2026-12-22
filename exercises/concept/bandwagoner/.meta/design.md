# Design

## Goal

Teach the `records` concept: values with named fields.

## Learning objectives

- Make a record, with or without punning.
- Read a field, including one in a record inside another.
- Copy a record with `with`, including a record inside another.
- Compare records field by field.

## Out of scope

- Defining a type: the types are given, since nothing compiles until the `.ml` and the `.mli` agree.
- Mutable fields, which belong to the `mutable-fields` concept.
- Records inside constructors, which only the concept's `about.md` covers.

## Concepts

- `records`: record types, making, reading, copying and comparing records.

## Prerequisites

- `lists` and `tuples`: other ways to keep values together, which the docs compare with records.

## Notes for maintainers

- The first task of `fsharp/bandwagoner` defines the types, which are given here.
  Task 5 is new, to practise copying a record inside another.
- F# compares records with `=`.
  With `Base`, that is a type error, so task 6 needs a comparison of every field, and the tests change one field at a time.
- `team` has to stay the last of the three types: its field `name` is then the one that OCaml assumes.
