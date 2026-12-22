# Hints

## General

- The book *OCaml Programming: Correct + Efficient + Beautiful* has a section about [`if`][ref-cs3110-if].
- The [Conditionals concept][concept-conditionals] shows how to choose between more than two cases.
- A function that you wrote for an earlier task can be called in a later one.

## 1. Calculate the success rate

- The conditions are tried in order, so each one only has to rule out what is left after those before it.
- Every branch must have the same type.
  The result is a `float`, so look closely at how you write 0% and 100%.

## 2. Calculate the production rate per hour

- Find how many cars are produced in all, then what fraction of them work.
- The speed is an `int` and the success rate is a `float`.
  The [Numbers concept][concept-numbers] shows how to [convert][ref-base-float-of-int] one to the other.

## 3. Calculate the number of working items per minute

- There are 60 minutes in an hour, and you already know the rate per hour.
- A [conversion][ref-base-int-of-float] from `float` to `int` discards the unfinished car.

[concept-conditionals]: https://exercism.org/tracks/ocaml/concepts/conditionals
[concept-numbers]: https://exercism.org/tracks/ocaml/concepts/numbers
[ref-base-float-of-int]: https://ocaml.org/p/base/latest/doc/base/Base/Float/index.html#val-of_int
[ref-base-int-of-float]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html#val-of_float
[ref-cs3110-if]: https://cs3110.github.io/textbook/chapters/basics/expressions.html#if-expressions
