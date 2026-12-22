# Learning

If you are new to OCaml, start with the concept exercises on this track.
Each one teaches a single idea, and needs only what the ones before it have taught.

These resources go further:

- The [tutorials on ocaml.org][ref-ocaml-docs] cover the language and its tools.
- [*OCaml Programming: Correct + Efficient + Beautiful*][ref-cs3110-book] is a free textbook, written for a university course.
- [*Real World OCaml*][ref-rwo-book] is a free book that uses the libraries by Jane Street, as this track does.
- The [OCaml manual][ref-manual-index] describes the whole language.

## Two libraries

OCaml comes with a [standard library][ref-stdlib-index], which is rather small.
[`Base`][ref-base-index] is a replacement for it, by the company Jane Street.
The concepts on this track teach `Base`, and it is installed for every exercise.
To use it, put this line at the top of your file:

```ocaml
open Base
```

After that, names such as `List` and `String` mean the modules from `Base`.
Many of their functions have the same names as in the standard library, but take their arguments differently.
For example, this checks whether all numbers in a list are lower than 10, with [`Base`'s `List`][ref-base-list]:

```ocaml
List.for_all [3; 5; 8] ~f:(fun n -> n < 10) (* => true *)
```

Without `open Base`, the function comes first, and has no label:

```ocaml
List.for_all (fun n -> n < 10) [3; 5; 8] (* => true *)
```

Most practice exercises start without `open Base`.
Add the line yourself if you want to write what the concepts have taught you.
If the compiler complains about a label such as `~f`, or about the order of the arguments, check first whether the line is there.

[ref-base-index]: https://ocaml.org/p/base/latest/doc/index.html
[ref-base-list]: https://ocaml.org/p/base/latest/doc/base/Base/List/index.html
[ref-cs3110-book]: https://cs3110.github.io/textbook/
[ref-manual-index]: https://ocaml.org/manual/5.5/index.html
[ref-ocaml-docs]: https://ocaml.org/docs
[ref-rwo-book]: https://dev.realworldocaml.org/
[ref-stdlib-index]: https://ocaml.org/manual/5.5/api/index.html
