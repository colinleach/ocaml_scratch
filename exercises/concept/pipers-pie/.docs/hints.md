# Hints

## General

- The [Tail Recursion concept][concept-tail-recursion] shows how a helper function carries the result so far.
- A call is not a tail call if anything is done with its result, such as multiplying it.
- The CS3110 textbook has a section about [tail recursion][ref-cs3110-tail-recursion].

## 1. Factorial

- The accumulator is the product so far.
- What does the accumulator have to start with, so that `factorial 0` is right?

## 2. Double factorial

- This is very close to the previous task: only the step to the next number changes.
- Counting down works for odd and even numbers alike, if the base case catches both 0 and 1.

## 3. Calculate π

- A function of its own for one term keeps the arithmetic apart from the recursion.
- The factorials are integers, and the terms are not, as the [Numbers concept][concept-numbers] explains.
- The helper needs two arguments: the sum so far, and `k`.
- Double the total only once, at the end.

## 4. Show how π gets better

- The function from task 3 gives each element of the list.
- The accumulator is a list.
  Think about the order in which its elements end up.

[concept-numbers]: https://exercism.org/tracks/ocaml/concepts/numbers
[concept-tail-recursion]: https://exercism.org/tracks/ocaml/concepts/tail-recursion
[ref-cs3110-tail-recursion]: https://cs3110.github.io/textbook/chapters/basics/functions.html#tail-recursion
