# About

OCaml has two main types of number:

- `int`, for whole numbers, such as `42` and `-7`;
- `float`, for numbers with a fractional part, such as `2.5` and `-0.01`.

```ocaml
let population = 1_500_000
let price = 2.5
let whole_price = 3.
let tiny = 1e-9
```

What makes a literal a `float` is a decimal point or an exponent.
Nothing is needed after the point, so `3.` is a `float`, and `3` is an `int`.
OCaml shows a `float` in the same way, with a point at the end where there is no fraction.

## Separate operators

Each type has its own operators, and those for `float` end in a point:

| Operation      | `int` | `float` |
| -------------- | ----- | ------- |
| addition       | `+`   | `+.`    |
| subtraction    | `-`   | `-.`    |
| multiplication | `*`   | `*.`    |
| division       | `/`   | `/.`    |
| power          | `**`  | `**.`   |
| remainder      | `%`   |         |

The `%` of `float` values has no operator like `+.`, but `Float.(7.5 % 2.)` calculates it.

```ocaml
7 * 2 (* => 14 *)
7.5 *. 2. (* => 15. *)
2 ** 10 (* => 1024 *)
```

OCaml never converts one type to the other by itself.
The operator says which type both sides must have, and a mixture is a compile error:

```text
2 | let a = 1 + 2.0
                ^^^
Error: The constant 2.0 has type float/2
       but an expression was expected of type int
       File "_none_", line 1:
         Definition of type float/2
```

You can ignore the `/2`, and the last two lines.

This looks strict beside Python or JavaScript, but it has a benefit: the compiler can work out every type without being told.

### Many `float` operations together

`Float.( ... )` gives the ordinary operators their `float` meaning, inside the parentheses only:

```ocaml
Float.(1.5 + 2. * 3.) (* => 7.5 *)
```

## Dividing integers

`/` on integers discards the fractional part, so it rounds towards zero:

```ocaml
7 / 2 (* => 3 *)
-7 / 2 (* => -3 *)
```

There are two ways to get a remainder, which differ for negative numbers:

```ocaml
7 % 2 (* => 1 *)
-7 % 2 (* => 1 *)
Int.rem (-7) 2 (* => -1 *)
```

- `%` always gives a result from 0 up to, but not including, the number on its right.
  That number must be positive.
- [`Int.rem`][ref-base-int] goes with `/`: its result takes the sign of the number being divided.
  Its result is what `mod` gives in OCaml without `Base`, and `%` in C, Java and JavaScript.

Dividing an integer by zero *raises an exception*, `Division_by_zero`, which stops the program unless the code handles it.
The [Exceptions concept][concept-exceptions] shows how.

## Functions in modules

The functions that work on numbers are in the modules [`Int`][ref-base-int] and [`Float`][ref-base-float].
Write the module's name, a point, and the function's name:

```ocaml
Int.abs (-7) (* => 7 *)
Int.max 3 8 (* => 8 *)
Float.sqrt 16. (* => 4. *)
Float.min 2.5 1.5 (* => 1.5 *)
```

A negative number as an argument needs parentheses.
Without them, `Int.abs -7` means `Int.abs - 7`, a subtraction, which is a type error.

## Converting

Conversions are functions too, so they are always visible in the code:

```ocaml
Float.of_int 7 (* => 7. *)
Int.of_float 3.99 (* => 3 *)
Int.of_float (-3.99) (* => -3 *)
```

`Int.of_float` discards the fractional part, which rounds towards zero.
`Float.to_int` does the same thing as `Int.of_float`, and `Int.to_float` the same as `Float.of_int`.

A common need is to divide two integers without losing the fraction.
Convert before dividing, not after:

```ocaml
Float.of_int 7 /. Float.of_int 2 (* => 3.5 *)
Float.of_int (7 / 2) (* => 3. *)
```

## Rounding

These functions give a `float` with no fractional part:

| Function                   | Rounds                         | `2.5` | `-2.5` |
| -------------------------- | ------------------------------ | ----- | ------ |
| `Float.round_down`         | towards negative infinity      | `2.`  | `-3.`  |
| `Float.round_up`           | towards positive infinity      | `3.`  | `-2.`  |
| `Float.round_towards_zero` | towards zero                   | `2.`  | `-2.`  |
| `Float.round_nearest`      | to the nearest, halves upwards | `3.`  | `-2.`  |

Follow one with `Int.of_float` to get an `int`:

```ocaml
Int.of_float (Float.round_nearest 2.7) (* => 3 *)
```

## Limits of `int`

An `int` has 63 bits, not 64, because OCaml keeps one bit for itself.
Its largest value is still huge:

```ocaml
Int.max_value (* => 4611686018427387903 *)
Int.max_value + 1 (* => -4611686018427387904 *)
```

As the second line shows, a result that does not fit wraps round, without any warning.
For whole numbers of any size, there is the library [`zarith`][web-zarith], which is not available on this track.

## Limits of `float`

A `float` is a 64-bit [floating-point number][wiki-floating-point], the same as a `double` in C and Java, or a number in JavaScript.
It has about 16 significant digits, and many decimal fractions cannot be stored exactly:

```ocaml
0.1 +. 0.2 (* => 0.300000000000000044 *)
```

So the tests on this track do not expect an exact `float`, but one that is very close.

Dividing a `float` by zero does not fail.
It gives one of the special values, which OCaml shows as `infinity`, `neg_infinity` and `nan`, "not a number":

```ocaml
1. /. 0. (* => infinity *)
-1. /. 0. (* => neg_infinity *)
0. /. 0. (* => nan *)
```

[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[ref-base-float]: https://ocaml.org/p/base/latest/doc/base/Base/Float/index.html
[ref-base-int]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html
[web-zarith]: https://github.com/ocaml/Zarith
[wiki-floating-point]: https://en.wikipedia.org/wiki/Floating-point_arithmetic
