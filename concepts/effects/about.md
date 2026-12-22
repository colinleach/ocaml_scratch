# About

An *effect* is a request that a function sends to whoever called it.
The function stops and waits, a *handler* somewhere further out decides what to do, and the function can go on with the answer.

Effects are new in OCaml 5, and the syntax on this page needs OCaml 5.3 or newer.
`Base` has nothing for them, so this page uses the module `Effect` of the standard library:

```ocaml
module Effect = Stdlib.Effect
```

## Like an exception, but you can go back

[Exceptions][concept-exceptions] also go to a handler further out.
But `raise` gives up: the function that raised the exception is over.
After `perform`, the handler can give an answer, and the function goes on from the same place.

|                         | Exception          | Effect                                   |
| ----------------------- | ------------------ | ---------------------------------------- |
| Declared with           | `exception E of t` | `type _ Effect.t += E : t -> r Effect.t` |
| Sent with               | `raise (E x)`      | `Effect.perform (E x)`                   |
| Handled with            | `try ... with E x` | `try ... with effect (E x), k`           |
| Can the function go on? | no                 | yes, with `continue k answer`            |

## Declaring and performing an effect

```ocaml
type _ Effect.t += Ask : string -> int Effect.t
```

This adds the effect `Ask` to the type `Effect.t`.
It carries a string, the question, and the answer will be an `int`.
`+=` adds a constructor to a type that already exists, and the form with a colon is the one that [GADTs][concept-gadts] use.

```ocaml
let area () =
  let width = Effect.perform (Ask "width") in
  let height = Effect.perform (Ask "height") in
  width * height
```

`area` knows what it needs, but not where the numbers come from.

## Handling an effect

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

- The first case is for the normal result of `f ()`.
- `effect Ask question, k` is for the effect.
  `k` is the *continuation*: the rest of `f`, which waits for the answer.
- `Effect.Deep.continue k answer` lets `f` go on.
  `Effect.perform` returns `answer` there.

The same function works with another handler, which could read the numbers from a file, or ask a user.
This one keeps a [list][concept-lists] of the questions in a [reference][concept-references], and always answers 1:

```ocaml
let questions = ref []

let with_log f =
  match f () with
  | result -> result
  | effect Ask question, k ->
    questions := question :: !questions;
    Effect.Deep.continue k 1
```

```ocaml
let result = with_log area
```

```ocaml
(result, List.rev !questions) (* => (1, ["width"; "height"]) *)
```

The handler stays in place after `continue`, so it handles the second question too.
Handlers of this kind are called *deep*.

## Not going back

A handler does not have to continue.
It can return something else, and the rest of the function never runs:

```ocaml
let without_answers f =
  match f () with
  | result -> Some result
  | effect Ask _, _ -> None
```

```ocaml
without_answers area (* => None *)
without_answers (fun () -> 5) (* => Some 5 *)
```

If the function has something to clean up, such as an open file, use `Effect.Deep.discontinue k e`.
It raises the exception `e` at the place where the function waits.

A continuation can be used only once.
A second `continue` with the same one raises the exception `Continuation_already_resumed`.

## No help from the types

The type of `area` is `unit -> int`, and does not mention `Ask`.
If there is no handler, the program compiles, and fails when it runs, with the exception `Effect.Unhandled`.
So document which effects a function performs, and keep the handlers close.

## What they are for

Most programs do not use effects directly, but libraries do:

- *Concurrency*: a function that waits for the network performs an effect.
  The handler keeps the continuation, lets another task run, and continues the first one when the data is there.
  The library Eio works in this way.
- *Generators*: a function that goes through a tree performs an effect for each element, and the handler gives them out one by one.
- *Tests*: the same code runs with real or with made-up answers.

For an ordinary result, or an ordinary error, use an [option][concept-options], a [result][concept-results] or an exception.
If a function only needs to be told where its data comes from, a function as an argument is simpler than an effect.

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-gadts]: https://exercism.org/tracks/ocaml/concepts/gadts
[concept-lists]: https://exercism.org/tracks/ocaml/concepts/lists
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
[concept-results]: https://exercism.org/tracks/ocaml/concepts/results
