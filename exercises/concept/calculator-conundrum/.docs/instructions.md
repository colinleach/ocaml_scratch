# Instructions

You are building a simple calculator for integers.
Most of the work is to handle what can go wrong.

These exceptions are already defined for you, in both files of the exercise:

```ocaml
exception Missing_operation
exception Unknown_operation of string
```

## 1. Calculate an average

Define the function `average`, of type `int list -> int`.
It takes a list of integers, and returns their average: the sum, divided by how many there are.
Use the normal division for integers, which discards the fraction.

If the list is empty, it raises the exception `Failure`, with the message `"no numbers"`.

```ocaml
average [2; 4; 9] (* => 5 *)
average [3; 4] (* => 3 *)
```

## 2. Evaluate an operation

Define the function `evaluate`, of type `int -> int -> string -> int`.
It takes two integers and an operation, and returns the result.
There are three operations: `"+"`, `"*"` and `"/"`.

- If the operation is an empty string, it raises `Missing_operation`.
- For any other string, it raises `Unknown_operation`, with this string.
- For a division by zero, it raises `Division_by_zero`, as OCaml does by itself.

```ocaml
evaluate 16 51 "+" (* => 67 *)
```

`evaluate 100 10 "-"` raises `Unknown_operation "-"`.

## 3. Show the calculation

Define the function `calculate`, of type `int -> int -> string -> string`.
It takes the same arguments as `evaluate`, but returns a string.
Normally, this is the whole calculation.
For a division by zero, it is `"Division by zero is not allowed."`.

The function does not handle the other exceptions: they go on to the caller.

```ocaml
calculate 16 51 "+" (* => "16 + 51 = 67" *)
calculate 512 0 "/" (* => "Division by zero is not allowed." *)
```

## 4. Report the errors

Users will type wrong operations, and the calculator should not stop when they do.

Define the function `try_calculate`, of type `int -> int -> string -> (string, string) Result.t`.
It takes the same arguments again, and never raises an exception:

- if `calculate` returns a string, it returns `Ok` with this string;
- for a missing operation, it returns `Error "Which operation?"`;
- for an unknown operation, it returns `Error` with `"I do not know "` and the operation.

```ocaml
try_calculate 16 51 "+" (* => Ok "16 + 51 = 67" *)
try_calculate 16 51 "-" (* => Error "I do not know -" *)
try_calculate 1 0 "/" (* => Ok "Division by zero is not allowed." *)
```

The last one is `Ok`, because `calculate` returns a string for a division by zero.
