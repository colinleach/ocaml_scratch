# Introduction

## Basics

OCaml is a compiled, statically typed, functional language: programs are built mainly from functions and from values that never change.

In this syllabus, `(* => ... *)` after an expression shows its value.

### Definitions

`let` gives a name to a value:

```ocaml
let width = 10
let height = width + 5
```

A name keeps its value: this is not a variable that can be changed later.
A definition can use only the names defined above it in the file.

### Functions

A function is defined with `let` too, with its parameters after its name:

```ocaml
let area width height = width * height
```

There are no parentheses or commas around the parameters, and there is no `return`.
The body is an expression, and its value is the function's result.

To call a function, write its name, then its arguments, separated by spaces:

```ocaml
area 3 4 (* => 12 *)
```

A function call comes before any operator, so an argument that is more than a name or a number needs parentheses:

```ocaml
area 3 4 + 1 (* => 13 *)
area 3 (4 + 1) (* => 15 *)
```

A negative number needs them too, as in `area 3 (-4)`.

### Local definitions

Inside a function, `let ... in` defines a name for use in the expression after the `in`:

```ocaml
let framed_area width height border =
  let outer_width = width + 2 * border in
  let outer_height = height + 2 * border in
  outer_width * outer_height
```

```ocaml
framed_area 3 4 1 (* => 30 *)
```

### Integers and types

`int` is the type of whole numbers, such as `42` and `-7`.
`+`, `-` and `*` add, subtract and multiply.
Multiplication comes first, and parentheses change the order:

```ocaml
2 + 3 * 4 (* => 14 *)
(2 + 3) * 4 (* => 20 *)
```

Every value has a type, but you rarely need to write it, since the compiler works it out.
The type of `area` is written `int -> int -> int`: it takes an `int`, then another `int`, and returns an `int`.
The last type is the result, and the others are the parameters.

In error messages, a type may be followed by `/2`, as in `int/2`.
It still means `int`, and you can ignore the lines about `File "_none_"` that come with it.

### Comments and names

A comment goes between `(*` and `*)`, and may run over several lines.

By convention, names are written in lower case, with underscores between words, as in `framed_area`.

### The exercise files

You write your code in the file that ends in `.ml`.
Its first line is `open Base`, which makes the functions of the library `Base` available.
Leave it there.

The file that ends in `.mli` is the *interface*.
It lists the values that the tests use, with their types, as in this line:

```ocaml
val area : int -> int -> int
```

You cannot change it, but it tells you what your code has to define.

To start with, the body of each function is a placeholder:

```ocaml
let area _ _ = failwith "'area' is missing"
```

`failwith` stops the function with an error, and the text in quotes is the message that you see in the test results.
Each `_` stands for a parameter.
Replace the whole body with your own code, and each `_` with a name.

No test runs until the whole file compiles, so fix any compiler errors first, starting with the first one.
