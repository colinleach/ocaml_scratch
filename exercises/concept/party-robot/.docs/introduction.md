# Introduction

## String Formatting

`Printf.sprintf` builds a string from a template and some values:

```ocaml
Printf.sprintf "%s is %d years old." "Ada" 36 (* => "Ada is 36 years old." *)
```

The first argument is the *format string*.
Each `%` in it starts a *conversion*, which stands for one of the arguments that follow, in the same order.
The rest of the text is copied as it is.

### Conversions

The letter says what type of value the conversion takes:

- `%s` takes a `string`;
- `%d` takes an `int`;
- `%f` takes a `float`;
- `%b` takes a `bool`.

`%%` gives a percent sign, and takes no value.

The compiler checks each argument against the format string, so giving a `float` to `%d` is a type error.
A call with too many arguments is an error too, with a long message that mentions `CamlinternalFormatBasics`.
If you see that name, count the conversions and the arguments.

### Width and precision

A number between the `%` and the letter sets the smallest *width* of the result.
Spaces fill the room on the left, or on the right after a `-`, and a `0` before the width fills it with zeros:

```ocaml
Printf.sprintf "[%5d]" 42 (* => "[   42]" *)
Printf.sprintf "[%-8s]" "tea" (* => "[tea     ]" *)
Printf.sprintf "%05d" 42 (* => "00042" *)
```

For a `float`, a point and a number set how many digits come after the decimal point:

```ocaml
Printf.sprintf "%.2f" 3.14159 (* => "3.14" *)
Printf.sprintf "%.1f" 2.77 (* => "2.8" *)
```

The value is rounded.

### Longer text

`\n` inside a string starts a new line of the text.

A backslash at the end of a line of code continues the string on the next line, and leaves out the spaces that the next line starts with:

```ocaml
let summary name visits =
  Printf.sprintf "%s has visited the museum %d times, \
                  and gets a free ticket." name visits
```

```ocaml
summary "Ada" 9 (* => "Ada has visited the museum 9 times, and gets a free ticket." *)
```

Without the backslash, the string contains the new line, and those spaces as well.

The format has to be written out as a literal.
You cannot join two formats with `^`, but you can join the results of two calls.
