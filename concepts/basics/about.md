# About

[OCaml][wiki-ocaml] is a compiled, statically typed language in the ML family, first released in 1996.
It is a *functional* language: programs are built mainly from functions and from values that never change.
It is also a practical one, with mutable data, loops and exceptions for when they help.

This track uses OCaml 5.5, with [`Base`][ref-base-index], a replacement for the standard library, made by the company Jane Street.

In this syllabus, `(* => ... *)` after an expression shows its value.

## Definitions

`let` gives a name to a value:

```ocaml
let width = 10
let height = width + 5
```

The name is *bound* to the value for good.
This is not a variable that can be assigned a new value later.
[Mutable data][concept-references] exists, but it is used only where it is needed.

A second `let` with the same name is allowed, but it does not change the first value.
It makes a new name that hides the old one, which is called *shadowing*.
Code above the second `let` still uses the old value.

OCaml reads a file from top to bottom, so a definition can use only the names above it:

```text
Error: Unbound value area
```

This message means that `area` is misspelled, or that its definition is further down the file.

## Functions

A [function][ref-ocaml-functions] is a value too, and is defined in the same way, with its parameters after its name:

```ocaml
let area width height = width * height
```

There are no parentheses or commas around the parameters, and there is no `return`.
The body is a single expression, and its value is the function's result.

To call a function, write its name, then its arguments, separated by spaces:

```ocaml
area 3 4 (* => 12 *)
```

This is called *function application*.
It binds more tightly than any operator, so parentheses are needed around an argument that is more than a name or a number, or that is negative:

```ocaml
area 3 4 + 1 (* => 13 *)
area 3 (4 + 1) (* => 15 *)
```

The first of these means `(area 3 4) + 1`.
Two mistakes are common:

- `area (3, 4)` passes a single argument, a pair of numbers, and is a type error.
  The [Tuples concept][concept-tuples] covers pairs.
- `area 3 -4` means `(area 3) - 4`, and is a type error too.
  Write `area 3 (-4)`.

A call with too few arguments is not an error by itself: it gives a new function that waits for the rest.
The [Currying concept][concept-currying] explains why.
Until then, if an error message says that something has a type with an arrow in it, such as `int -> int`, check whether an argument is missing.

## Local definitions

`let ... in` defines a name that exists only in the expression after `in`:

```ocaml
let framed_area width height border =
  let outer_width = width + 2 * border in
  let outer_height = height + 2 * border in
  outer_width * outer_height
```

```ocaml
framed_area 3 4 1 (* => 30 *)
```

The whole of `let x = ... in ...` is itself an expression, whose value is the part after the `in`.
At the top level of a file, a definition has no `in`.

Leaving out an `in`, or adding one at the top level, is one of the most common syntax errors for beginners.
The compiler often reports it some lines further down, where it finds something it did not expect, so look above the line in the message.

## Types

Every expression has a type, which the compiler works out before the program runs.
You rarely need to write types, thanks to [type inference][wiki-type-inference]: since `*` works only on integers, the compiler knows that `area` takes two integers and returns one.

The type of `area` is written like this:

```ocaml
val area : int -> int -> int
```

Read it from left to right: the function takes an `int`, then another `int`, and returns an `int`.
The last type is the result, and the others are the parameters, in order.

You can add a type, called an *annotation*, to a parameter, a result or any expression.
It goes in parentheses, except for the result:

```ocaml
let double (n : int) : int = 2 * n
```

An annotation never converts a value.
It asks the compiler to check that the type is what you expected, which can make an error message clearer.

With `Base`, error messages sometimes say `int/2` where you might expect `int`.
The `/2` tells apart two definitions with the same name, and here both are the same type, so you can ignore it.
The lines about `File "_none_"` belong to it, and do not help either.
Some tools say `Base__Int.t` or `Base.int`, which are other names for `int`.

## Integers

`int` is the type of whole numbers, such as `42` and `-7`.
Underscores make long numbers easier to read, as in `1_000_000`.

| Operator | Meaning        | Example | Result |
| -------- | -------------- | ------- | ------ |
| `+`      | addition       | `2 + 3` | 5      |
| `-`      | subtraction    | `2 - 3` | -1     |
| `*`      | multiplication | `2 * 3` | 6      |

Multiplication comes before addition and subtraction, and parentheses change the [order][ref-manual-precedence]:

```ocaml
2 + 3 * 4 (* => 14 *)
(2 + 3) * 4 (* => 20 *)
```

These operators work only on `int`.
The [Numbers concept][concept-numbers] covers division and the numbers with a fractional part, which have operators of their own.

## Comments

A [comment][ref-manual-comments] goes between `(*` and `*)`, and may run over several lines:

```ocaml
(* The number of tiles along
   the longer wall. *)
let tiles = 12 (* tiles, not meters *)
```

Comments can be nested, so you can put `(*` and `*)` around code that already has comments in it.
There is no special form for a comment on one line.

A comment that starts with `(**` is a *documentation comment*, which tools turn into web pages.
The interface files in the exercises use them.

## Names

A name for a value or a function starts with a lower-case letter or an underscore, followed by letters, digits, underscores and [apostrophes][ref-manual-identifiers].
OCaml is case-sensitive, and the case of the first letter matters: names that start with a capital letter are for modules, such as `Base`, and a few other things.

By convention, names of several words are written in [snake_case][wiki-snake-case], as in `framed_area`.

A name that starts with an underscore, or `_` alone, marks a parameter that the function does not use.
Without the underscore, the compiler can warn about it.

## Layout

The compiler ignores indentation and line breaks.
OCaml programmers indent by two spaces, and most of them let the tool [`ocamlformat`][ref-ocaml-formatting] lay out their code.

## Modules and `open Base`

Each `.ml` file is a *module*, named after the file, with a capital letter: `lasagna.ml` is the module `Lasagna`.
The [Modules concept][concept-modules] covers modules in full.

Every exercise file in this syllabus starts with this line:

```ocaml
open Base
```

It makes the names in the module `Base` available, without writing `Base.` before each one.
`Base` replaces much of OCaml's own standard library, with more functions and fewer surprises.
Some things behave differently with it, so code from a book or a website may need changes; the docs in this syllabus always assume `open Base`.

## The interface file

An exercise has a second file, which ends in `.mli`.
It is the module's *interface*: it lists the values that the module makes available to other code, with their types:

```ocaml
val area : int -> int -> int
(** [area width height] is the area of a rectangle. *)
```

The tests can use only what is listed there.
Your file may define other names as well, and they stay private to it.

The compiler checks your file against the interface.
If a name is missing, or has another type, you see a message like this one, and no tests run:

```text
Error: The implementation shapes.ml does not match the interface shapes.mli:
       Values do not match:
         val area : int -> int
       is not included in
         val area : int -> int -> int
```

The first type is what your code defines, and the second is what the interface asks for.

## Placeholders in the exercises

The body of each function in an exercise is a placeholder:

```ocaml
let area _ _ = failwith "'area' is missing"
```

`failwith` stops the function with an error, and the text in quotes is the message that you see in the test results.
Each `_` stands for a parameter: give them names when you replace the body with your own code.

`failwith` *raises an exception*, which the [Exceptions concept][concept-exceptions] covers.

[concept-currying]: https://exercism.org/tracks/ocaml/concepts/currying
[concept-exceptions]: https://exercism.org/tracks/ocaml/concepts/exceptions
[concept-modules]: https://exercism.org/tracks/ocaml/concepts/modules
[concept-numbers]: https://exercism.org/tracks/ocaml/concepts/numbers
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
[concept-tuples]: https://exercism.org/tracks/ocaml/concepts/tuples
[ref-base-index]: https://ocaml.org/p/base/latest/doc/index.html
[ref-manual-comments]: https://ocaml.org/manual/5.5/lex.html#sss:lex:comments
[ref-manual-identifiers]: https://ocaml.org/manual/5.5/lex.html#sss:lex:identifiers
[ref-manual-precedence]: https://ocaml.org/manual/5.5/expr.html#ss:precedence-and-associativity
[ref-ocaml-formatting]: https://ocaml.org/docs/formatting-your-code
[ref-ocaml-functions]: https://ocaml.org/docs/values-and-functions
[wiki-ocaml]: https://en.wikipedia.org/wiki/OCaml
[wiki-snake-case]: https://en.wikipedia.org/wiki/Snake_case
[wiki-type-inference]: https://en.wikipedia.org/wiki/Type_inference
