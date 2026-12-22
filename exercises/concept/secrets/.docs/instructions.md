# Instructions

A friend has sent you a message with an important secret.
To keep others from reading it, the friend has scrambled it by changing its bits.
You are to write the functions that help to decrypt it.

All the values and masks are `int` numbers.
OCaml shows an `int` in base ten, so the examples give the binary form of each result below them.

## 1. Shift back the bits

The first step is to undo a shift, by moving the bits back to the right.

Define the function `shift_back`, of type `int -> int -> int`.
It takes a value and a number of places, from 0 to 62.
It returns the value moved that many places to the right, with zeros coming in on the left.

```ocaml
shift_back 0b1001 2 (* => 2 *)
```

In binary, the result is `0b0010`.

## 2. Set some bits

Define the function `set_bits`, of type `int -> int -> int`.
It takes a value and a mask.
It returns the value with a 1 in every position where the mask has a 1, and the other bits unchanged.

```ocaml
set_bits 0b0110 0b0101 (* => 7 *)
```

In binary, the result is `0b0111`.

## 3. Flip specific bits

Define the function `flip_bits`, of type `int -> int -> int`.
It takes a value and a mask.
It returns the value with every bit turned over where the mask has a 1, and the other bits unchanged.

```ocaml
flip_bits 0b1100 0b0101 (* => 9 *)
```

In binary, the result is `0b1001`.

## 4. Clear specific bits

Define the function `clear_bits`, of type `int -> int -> int`.
It takes a value and a mask.
It returns the value with a 0 in every position where the mask has a 1, and the other bits unchanged.

```ocaml
clear_bits 0b0110 0b0101 (* => 2 *)
```

In binary, the result is `0b0010`.

## 5. Check a single bit

Define the function `is_bit_set`, of type `int -> int -> bool`.
It takes a value and a position, from 0 to 62, where 0 is the rightmost bit.
It returns `true` if the bit at that position is 1, and `false` if it is 0.

```ocaml
is_bit_set 0b0101 2 (* => true *)
is_bit_set 0b0101 1 (* => false *)
```
