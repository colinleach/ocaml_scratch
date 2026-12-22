# About

Building text with `^` and conversions becomes hard to read when there are many parts.
[`Printf.sprintf`][ref-base-sprintf] fills the values into a template instead:

```ocaml
Printf.sprintf "%s is %d years old." "Ada" 36 (* => "Ada is 36 years old." *)
```

The name comes from C, whose function `sprintf` has the same purpose, as do similar functions in many other languages.

The first argument is the *format string*.
Each `%` in it starts a *conversion*, which stands for one of the arguments that follow, in the same order.
The rest of the text is copied as it is.

## Conversions

The letter that ends a conversion says what type of value it takes, and how to show it.
These are the [most useful][ref-stdlib-printf]:

| Conversion   | Takes    | Example value | Result       |
| ------------ | -------- | ------------- | ------------ |
| `%s`         | `string` | `"hi"`        | `hi`         |
| `%d` or `%i` | `int`    | `255`         | `255`        |
| `%x`         | `int`    | `255`         | `ff`         |
| `%X`         | `int`    | `255`         | `FF`         |
| `%f`         | `float`  | `2.5`         | `2.500000`   |
| `%e`         | `float`  | `1234.5`      | `1.234500e+03` |
| `%b`         | `bool`   | `true`        | `true`       |
| `%c`         | `char`   | `'a'`         | `a`          |
| `%S`         | `string` | `"hi"`        | `"hi"`       |

`char`, the type of a single character, has its own [Chars concept][concept-chars].

`%%` gives a percent sign, and takes no value:

```ocaml
Printf.sprintf "%d%% done" 75 (* => "75% done" *)
```

`%S`, with a capital letter, shows a string as an OCaml literal, with its quotes and escapes.
That helps when you are looking for stray spaces.

## Width, padding and precision

More details can go between the `%` and the letter.

A number sets the smallest *width*.
The value is moved to the right, with spaces in front of it, or to the left if there is a `-`:

```ocaml
Printf.sprintf "[%5d]" 42 (* => "[   42]" *)
Printf.sprintf "[%-5d]" 42 (* => "[42   ]" *)
Printf.sprintf "[%-8s]" "tea" (* => "[tea     ]" *)
```

A value that needs more room than that is never cut short.

A `0` before the width fills the space with zeros:

```ocaml
Printf.sprintf "%05d" 42 (* => "00042" *)
```

For a `float`, a point and a number set how many digits come after the decimal point.
The value is rounded:

```ocaml
Printf.sprintf "%.2f" 3.14159 (* => "3.14" *)
Printf.sprintf "%.0f" 3.7 (* => "4" *)
Printf.sprintf "%8.2f" 3.14159 (* => "    3.14" *)
```

In the last one, the width of 8 counts every character of the result, including the point.

A `+` shows the sign of positive numbers too, and a `*` takes the width from another argument, an `int` that comes before the value:

```ocaml
Printf.sprintf "%+d" 5 (* => "+5" *)
Printf.sprintf "%*d" 6 42 (* => "    42" *)
```

The width counts bytes, so columns do not line up when the text has characters such as `é`, which take more than one.

## The compiler checks the format

In C, a mistake in a format string can crash the program or print nonsense.
OCaml reads the format string when it compiles the code, and checks each argument against it:

```text
Error: The constant 1.5 has type float/2
       but an expression was expected of type int/2
```

Here `%d` was given a `float`.

A call with too many arguments is an error too, but its message is long, and mentions `CamlinternalFormatBasics`.
If you see that name, count the conversions and the arguments.

A call with too few arguments is not an error, but a function that waits for the rest, as with any other function.
The [Currying concept][concept-currying] explains why.

Because of this check, the format has to be a literal in the code.
A variable that holds a `string` does not work:

```text
Error: The value fmt has type string/2 but an expression was expected of type
         ('a -> 'b, unit/2, string/2) Stdlib.format =
```

For the same reason, two format strings cannot be joined with `^`.
Break a long literal with a backslash at the end of the line, which leaves out the line break and the spaces that start the next line:

```ocaml
let summary name visits =
  Printf.sprintf "%s has visited the museum %d times, \
                  and gets a free ticket." name visits
```

```ocaml
summary "Ada" 9 (* => "Ada has visited the museum 9 times, and gets a free ticket." *)
```

## Printing

`Printf` in OCaml's standard library also has `printf`, which prints the text at once.
`Base` leaves it out, because `Base` does no input or output.
In a program of your own, you can reach it as `Stdlib.Printf.printf`:

```ocaml
let () = Stdlib.Printf.printf "%d bottles\n" 99
```

## Error messages

`Printf.failwithf` builds a message and then fails with it, as `failwith` does.
It needs `()` as an extra last argument:

```ocaml
let check_age age = if age < 0 then Printf.failwithf "bad age: %d" age () else age
```

[concept-chars]: https://exercism.org/tracks/ocaml/concepts/chars
[concept-currying]: https://exercism.org/tracks/ocaml/concepts/currying
[ref-base-sprintf]: https://ocaml.org/p/base/latest/doc/base/Base/Printf/index.html#val-sprintf
[ref-stdlib-printf]: https://ocaml.org/manual/5.5/api/Printf.html#VALfprintf
