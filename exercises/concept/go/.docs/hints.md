# Hints

## General

- The OCaml manual has a page about [binding operators][ref-manual-binding-operators].
- The [Binding Operators concept][concept-binding-operators] shows how to define and use `let*`.

## 1. Define `let*`

- It takes two arguments: a result, and a function for what comes after `in`.
- The module `Result` has a [function][ref-base-result-bind] that does the work, whose function argument has a label.

## 2. Apply two rules

- A rule is a function, so you can call it with a game.
- With `let*`, you can call the new game `game` too, so that you cannot use the old one by mistake.

## 3. Change the player

- The [Records concept][concept-records] shows how to copy a record with another value in one field.

## 4. Try a move

- Three of the rules return a result, and one returns a game, which makes a difference for the `let`.
- If the compiler says that `try_move` does not match the interface, look at which kind of `let` you used for the capture rule.
- The last step cannot fail, but the function has to return a result.

## 5. Play a move

- The function from task 4 does most of the work.
- Its result does not contain the original game when a rule is broken, but you still have it.

[concept-binding-operators]: https://exercism.org/tracks/ocaml/concepts/binding-operators
[concept-records]: https://exercism.org/tracks/ocaml/concepts/records
[ref-base-result-bind]: https://ocaml.org/p/base/latest/doc/base/Base/Result/index.html#val-bind
[ref-manual-binding-operators]: https://ocaml.org/manual/5.5/bindingops.html
