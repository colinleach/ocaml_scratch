# Introduction

An *effect* is a request that a function sends to whoever called it.
It is like an [exception][concept-exceptions], but the function can go on afterwards, with an answer.

Effects are new in OCaml 5, and the syntax on this page needs OCaml 5.3 or newer.
Their functions are in the standard library, not in `Base`, so the first line gives its module `Effect` a name that `Base` does not object to:

```ocaml
module Effect = Stdlib.Effect

type _ Effect.t += Ask : string -> int Effect.t
```

This declares the effect `Ask`, which carries a string, and expects an `int` as the answer.
`+=` adds a constructor to a type that already exists.
After the colon come the type of what the effect carries, and, before `Effect.t`, the type of the answer.
`Effect.perform` sends it:

```ocaml
let area () =
  let width = Effect.perform (Ask "width") in
  let height = Effect.perform (Ask "height") in
  width * height
```

A handler looks like a case for an exception, with the word `effect`:

```ocaml
let with_fixed_answers f =
  match f () with
  | result -> result
  | effect Ask question, k ->
    let answer = if String.equal question "width" then 6 else 7 in
    Effect.Deep.continue k answer
```

```ocaml
with_fixed_answers area (* => 42 *)
```

`k` is the *continuation*, which is the rest of the function that waits for the answer.
`continue` lets it go on.

Most programs do not use effects directly.
They are the foundation of libraries for concurrency, in which many tasks take turns.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
