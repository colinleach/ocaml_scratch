# Hints

## General

- The OCaml website has a section about [records][ref-ocaml-records].
- The [Records concept][concept-records] shows how to make, copy and compare records.

## 1. Create a coach

- A record needs a value for each of its fields.
- If your parameters have the same names as the fields, there is a shorter way to write the record.

## 2. Create the stats of a team

- This works in the same way as the previous task.

## 3. Create a team

- A field that holds a record is filled in like any other field.

## 4. Replace the coach

- There is no need to write all the fields again: use `with` to copy the team.

## 5. Add a win

- The wins are in a record inside the team's record, so there are two records to copy.
- The new number of wins depends on the old one, which you can read with `.`.

## 6. Check for the same team

- `=` works only on integers, so use the functions from the modules `String` and `Bool` for the other fields.
- A function of its own for comparing two coaches, and another for the stats, keep the main one short.
- If OCaml thinks that a coach is a `team`, give the parameter a type, since both have a `name`.

## 7. Decide whether to root for a team

- The [Booleans concept][concept-booleans] shows how to join conditions of which only one has to be true.
- `former_player` is already a `bool`, so there is nothing to compare it with.

[concept-booleans]: https://exercism.org/tracks/ocaml/concepts/booleans
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[ref-ocaml-records]: https://ocaml.org/docs/basic-data-types#records
