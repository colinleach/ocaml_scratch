# Introduction

## Numbers

OCaml has two main types of number:

- `int`, for whole numbers, such as `42` and `-7`;
- `float`, for numbers with a fractional part, such as `2.5` and `-0.01`.

A number with a decimal point is a `float`, even with nothing after the point: `3.` is a `float`, and `3` is an `int`.

### Separate operators

Each type has its own operators, and those for `float` end in a point: `+.`, `-.`, `*.` and `/.`.

```ocaml
7 * 2 (* => 14 *)
7.5 *. 2. (* => 15. *)
```

The operator says which type both sides must have.
OCaml never converts a number by itself, so `7.5 *. 2` is a compile error, and so is `7.5 * 2`.

### Dividing integers

`/` on two `int` values discards the fractional part of the result.
`%` gives the remainder:

```ocaml
7 / 2 (* => 3 *)
7 % 2 (* => 1 *)
```

### Converting

To convert between the two types, call a function.
`Int` and `Float` are *modules*, collections of functions for each type.
To use a function from a module, write the module's name, a point, and the function's name:

```ocaml
Float.of_int 7 (* => 7. *)
Int.of_float 3.99 (* => 3 *)
```

`Int.of_float` discards the fractional part.

Convert before you divide, if you want to keep the fraction:

```ocaml
Float.of_int 7 /. 2. (* => 3.5 *)
Float.of_int (7 / 2) (* => 3. *)
```

The modules have other functions, such as these:

```ocaml
Float.round_down 3.7 (* => 3. *)
Float.round_nearest 3.7 (* => 4. *)
Int.abs (-7) (* => 7 *)
```

The result of `Float.round_down` and `Float.round_nearest` is still a `float`.
A negative number as an argument needs parentheses, or the `-` is taken for a subtraction.

### Rounding errors

Many fractions, such as 0.1, cannot be stored exactly in a `float`, so a result can be very slightly different from the exact answer.
The tests allow for this.
