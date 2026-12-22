# Introduction

An *effect* is a request that a function sends to whoever called it.
It is like an exception, but the function can go on afterwards, with an answer.

Effects are new in OCaml 5, and their functions are in the standard library, not in `Base`:

```ocaml
module Effect = Stdlib.Effect

type _ Effect.t += Ask : string -> int Effect.t
```

This declares the effect `Ask`, which carries a string, and expects an `int` as the answer.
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
