# Tests

Because OCaml is a compiled language you need to compile your submission and the test code before you can run the tests.
We use [`dune`](https://dune.build/) to build.
Each folder has a dune file specifying how to build and also a Makefile which delegates to dune.

To compile and run the tests, simply type from the exercise folder:

```bash
make
```

If there are several compiler errors, start with the first one.
Warnings do not stop the tests, but they often point to a mistake.

## Tests on the website

On the website, each test has its own result, with a message if it fails.
If your code does not compile, you see the compiler's message in place of the results.

Text that your code prints does not appear there.
To see the value of an expression while you work on your own computer, try it in [`utop`][ref-ocaml-utop], or print it:

```ocaml
let () = Stdlib.Printf.printf "%d\n" (6 * 7)
```

## Creating Your First OCaml Module

To create a module that can be used with the test in the `bob` exercise put the following in a file named `bob.ml`:

```ocaml
open Base

let response_for input = failwith "TODO"
```

[ref-ocaml-utop]: https://ocaml.org/docs/toplevel-introduction
