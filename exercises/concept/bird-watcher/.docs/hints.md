# Hints

## General

- The OCaml website has a page about [loops][ref-ocaml-loops].
- The [Loops concept][concept-loops] shows how to collect a result, and how to stop a search.
- If the tests take too long, one of your `while` loops probably never ends.

## 1. Count all the birds

- Keep the total in a reference, and add each count to it.
- The loop has no value, so return the content of the reference after it.

## 2. Count the birds in a week

- First work out the position of the first day of the week.
  It is 0 for week 1, and 7 for week 2.
- Both bounds of a `for` loop are included.

## 3. Fix a mistake

- The first day has the position 0, the third has the position 2, and so on.
- An `if` without an `else` can leave out the other days.
- The [Arrays concept][concept-arrays] shows how to replace an element.

## 4. Find out how long it took

- You do not know the number of rounds in advance.
- There are two reasons to stop: the goal is reached, or there are no more days.
- After the loop, find out which of the two it was.

## 5. Find the last day without birds

- Start at the end of the array, and go back.
- Make sure that the loop checks the position before it looks at the element there.

[concept-arrays]: https://exercism.org/tracks/ocaml/concepts/arrays
[concept-loops]: https://exercism.org/tracks/ocaml/concepts/loops
[ref-ocaml-loops]: https://ocaml.org/docs/loops-recursion#for-loops-and-while-loops
