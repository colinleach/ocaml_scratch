# About

A computer stores an `int` as a row of [binary digits][wiki-binary], or *bits*, each 0 or 1.
Bitwise operations work on those bits directly.
They are used for compact sets of flags, colours, checksums, network protocols and talking to hardware.

## Writing numbers in other bases

A prefix says that an integer literal is not in base ten:

```ocaml
0b1010 (* => 10 *)
0xff (* => 255 *)
0o17 (* => 15 *)
```

- `0b` starts a binary number.
- `0x` starts a hexadecimal number, in base 16, where each digit stands for four bits.
- `0o` starts an octal number, in base 8.

Underscores can separate groups of digits, as in `0b1111_0000`.

This is only a way of writing the number: `0b1010` and `10` are the same `int`, and OCaml always shows it as `10`.
To see another base, convert the number to text:

```ocaml
Int.Binary.to_string 10 (* => "0b1010" *)
Int.Hex.to_string 255 (* => "0xff" *)
```

## Combining bits

These [operators][ref-manual-operators] combine two integers, one pair of bits at a time.
The names start with `l` for *logical*:

| Operator | Name         | A bit of the result is 1 when |
| -------- | ------------ | ----------------------------- |
| `land`   | and          | both bits are 1               |
| `lor`    | or           | at least one bit is 1         |
| `lxor`   | exclusive or | exactly one bit is 1          |

They are words, but they go between their operands, like `+`:

```ocaml
0b1100 land 0b1010 (* => 8 *)
0b1100 lor 0b1010 (* => 14 *)
0b1100 lxor 0b1010 (* => 6 *)
```

In binary, the results are `0b1000`, `0b1110` and `0b0110`.

`lnot` is a function with one parameter, which turns over every bit:

```ocaml
lnot 0 (* => -1 *)
lnot 5 (* => -6 *)
```

The results are negative because the leftmost bit, which shows the sign, is turned over too.
Negative numbers are stored in [two's complement][wiki-twos-complement], so `lnot n` is always `-n - 1`.

`&&`, `||` and `not` are different operations, which work only on `bool` values.

## Masks

A *mask* is a number whose 1 bits choose which bits of another number to work on.
Each operator does something different with the chosen bits:

| To do this to the chosen bits | Use                     |
| ----------------------------- | ----------------------- |
| keep them, and clear the rest | `value land mask`       |
| set them to 1                 | `value lor mask`        |
| turn them over                | `value lxor mask`       |
| clear them to 0               | `value land lnot mask`  |

In the last one, `lnot mask` is a function call, so it comes first and needs no parentheses.

## Shifting

A shift moves all the bits to the left or right:

```ocaml
0b0011 lsl 2 (* => 12 *)
0b1100 lsr 2 (* => 3 *)
```

- `lsl` moves the bits left, and zeros come in on the right.
  Each place multiplies the number by 2, as long as the result fits.
- `lsr` moves the bits right, and zeros come in on the left.
- `asr` moves the bits right, and copies of the sign bit come in on the left.

`lsr` and `asr` differ only for negative numbers:

```ocaml
(-8) asr 1 (* => -4 *)
(-8) lsr 1 (* => 4611686018427387900 *)
```

In both cases, the bits that fall off the right-hand end are lost.

`1 lsl n` is a number with a single 1, at position `n`, counting from 0 on the right.
It is the usual way to make a mask for one bit.

An `int` has 63 bits, so a shift should be by 0 to 62 places.
The result of any other shift is not specified.

## Precedence

The bitwise operators do not have the precedence that you may know from other languages:

- shifts come first, before multiplication;
- `land`, `lor` and `lxor` are on the same level as `*` and `/`, and are worked out from left to right;
- all of them come before `+`, `-` and the comparisons.

```ocaml
1 + 2 lsl 3 (* => 17 *)
5 land 1 + 1 (* => 2 *)
6 land 3 = 2 (* => true *)
```

The second line means `(5 land 1) + 1`, and the third means `(6 land 3) = 2`.
The third would need parentheses in C, Java and JavaScript.

Since `land`, `lor` and `lxor` share a level, put parentheses around each part when you mix them:

```ocaml
6 lxor 3 land 1 (* => 1 *)
6 lxor (3 land 1) (* => 7 *)
```

## Functions in `Int`

The module [`Int`][ref-base-int] has the same operations as functions, such as `Int.bit_and` and `Int.shift_left`, and a few others:

```ocaml
Int.popcount 0b1011 (* => 3 *)
Int.ctz 0b1000 (* => 3 *)
Int.is_pow2 64 (* => true *)
```

`Int.popcount` counts the 1 bits, `Int.ctz` counts the zeros at the right-hand end, and `Int.is_pow2` tells whether a number is a power of 2.

`Base` also has the modules `Int32`, `Int63` and `Int64`, for integers of a fixed size.
They are useful when a file format or a protocol needs exactly 32 or 64 bits.

[ref-base-int]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html
[ref-manual-operators]: https://ocaml.org/manual/5.5/expr.html#ss:expr-operators
[wiki-binary]: https://en.wikipedia.org/wiki/Binary_number
[wiki-twos-complement]: https://en.wikipedia.org/wiki/Two%27s_complement
