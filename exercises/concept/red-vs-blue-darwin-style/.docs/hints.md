# Hints

## General

- The OCaml website has a page about [modules][ref-ocaml-modules].
- The [Modules concept][concept-modules] shows how to define a module, and how to use what is inside.

## 1. Build the red car

- Inside the module, the type is just `t`, and the fields need no prefix.
- The [Records concept][concept-records] shows how to make a new record from an old one.

## 2. Build the blue car

- The names are the same as in task 1, but they belong to another module.
- The car drives with its old speed, and is faster only the next time.

## 3. Display the cars

- The numbers have to be [turned into strings][ref-base-int-to-string].

## 4. Drive both cars

- Outside of the modules, each function needs the name of its module.

## 5. Find out who leads

- Both types have a field `distance`, so tell the compiler which car belongs to which type.

## 6. Build a purple car

- After `include Blue`, you can still use the function of the blue team, with the name of its module.
- Drive the car that comes out of the first drive.

[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[ref-base-int-to-string]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html#val-to_string
[ref-ocaml-modules]: https://ocaml.org/docs/modules
