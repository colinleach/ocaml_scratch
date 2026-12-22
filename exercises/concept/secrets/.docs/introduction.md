# Introduction

## Bitwise Operations

A computer stores an `int` as a row of binary digits, or *bits*, each 0 or 1.
Bitwise operations work on those bits directly.

### Binary numbers

A number that starts with `0b` is written in binary:

```ocaml
0b1010 (* => 10 *)
```

This is only a way of writing the number.
`0b1010` and `10` are the same `int`, and OCaml always shows it as `10`.

### Combining bits

These operators combine two integers, one pair of bits at a time:

- `land` (and) gives 1 where both bits are 1;
- `lor` (or) gives 1 where at least one bit is 1;
- `lxor` (exclusive or) gives 1 where exactly one bit is 1.

They are words, but they go between two values, like `+`:

```ocaml
0b1100 land 0b1010 (* => 8 *)
0b1100 lor 0b1010 (* => 14 *)
0b1100 lxor 0b1010 (* => 6 *)
```

In binary, the results are `0b1000`, `0b1110` and `0b0110`.

`lnot` is a function with one parameter, which turns over every bit of a number, from 0 to 1 or from 1 to 0:

```ocaml
lnot 5 (* => -6 *)
```

The result is negative because the leftmost bit, which shows the sign, is turned over too.

A number that is used to choose some bits of another is called a *mask*.
For example, `value land 0b1111` keeps the four rightmost bits of `value`, and clears the rest to 0:

```ocaml
0b110101 land 0b1111 (* => 5 *)
```

### Shifting bits

- `lsl` moves the bits to the left, and zeros come in on the right.
- `lsr` moves the bits to the right, and zeros come in on the left.
  The bits that fall off the right-hand end are lost.

```ocaml
0b0011 lsl 2 (* => 12 *)
0b1101 lsr 2 (* => 3 *)
```

In binary, the results are `0b1100` and `0b0011`.

Bits are counted from the right, starting at 0, so `1 lsl n` has a single 1, at position `n`:

```ocaml
1 lsl 3 (* => 8 *)
```

### Order

All of these operators come before `+`, `-` and the comparisons, and shifts come before the others.
So `value land 1 = 1` means `(value land 1) = 1`.
