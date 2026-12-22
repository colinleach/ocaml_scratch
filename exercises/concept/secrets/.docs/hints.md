# Hints

## General

- The OCaml manual lists all the [operators][ref-manual-operators].
- It can help to write both numbers in binary, one below the other, and to work out each bit of the result.
- The [Bitwise Operations concept][concept-bitwise-operations] says what each operator does with a pair of bits.

## 1. Shift back the bits

- The concept describes a shift in each direction: choose the one that moves the bits to the right.

## 2. Set some bits

- Look for the operator whose result is 1 when *either* bit is 1.

## 3. Flip specific bits

- Look for the operator whose result is 1 when the two bits are different.

## 4. Clear specific bits

- One operator keeps only the bits that are 1 in the mask, which is the opposite of what you want.
- So first turn over every bit of the mask.

## 5. Check a single bit

- Make a mask with a single 1, at the right position.
- Use it to clear every other bit of the value, then see whether anything is left.
- The result is a `bool`, which a comparison from the [Conditionals concept][concept-conditionals] gives you directly.

[concept-bitwise-operations]: https://exercism.org/tracks/ocaml/concepts/bitwise-operations
[concept-conditionals]: https://exercism.org/tracks/ocaml/concepts/conditionals
[ref-manual-operators]: https://ocaml.org/manual/5.5/expr.html#ss:expr-operators
