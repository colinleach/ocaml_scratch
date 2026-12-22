# Introduction

## Exceptions

An *exception* interrupts a program when it cannot go on in the normal way.
When a function *raises* an exception, it stops at once, and returns nothing.
So does the function that called it, until one of them *handles* the exception.

### Raising an exception

`failwith` raises the exception `Failure`, with a message:

```ocaml
let letter_grade score =
  if score < 0 then failwith "negative score"
  else if score >= 50 then "pass"
  else "fail"
```

It can stand where a value of any type is expected, since it never returns one.

You can also define exceptions of your own.
They look like the constructors of a [variant][concept-variants], and can hold data in the same way.
`raise` raises them:

```ocaml
exception Empty_cart
exception Not_enough_money of int

let pay wallet price =
  if price = 0 then raise Empty_cart
  else if wallet < price then raise (Not_enough_money (price - wallet))
  else wallet - price
```

```ocaml
pay 20 15 (* => 5 *)
```

`pay 20 25` raises the exception `Not_enough_money 5`.

OCaml raises some exceptions itself.
For example, dividing an integer by 0 raises `Division_by_zero`.

### Handling an exception

`try ... with` has cases for the exceptions that may come up:

```ocaml
let pay_or_explain wallet price =
  try "You have " ^ Int.to_string (pay wallet price) ^ " left" with
  | Empty_cart -> "There is nothing to pay"
  | Not_enough_money missing -> "You need " ^ Int.to_string missing ^ " more"
```

```ocaml
pay_or_explain 20 15 (* => "You have 5 left" *)
pay_or_explain 20 25 (* => "You need 5 more" *)
```

If there is no exception, the result is the value between `try` and `with`.
An exception that matches none of the cases goes on to the caller.

A `match` can have cases for values and for exceptions:

```ocaml
let divide a b =
  match a / b with
  | quotient -> Ok quotient
  | exception Division_by_zero -> Error "division by zero"
```

```ocaml
divide 7 2 (* => Ok 3 *)
divide 7 0 (* => Error "division by zero" *)
```

### Exception, option or result?

The type of a function does not say which exceptions it can raise, so the compiler cannot remind the caller to handle them.

- Use an [option][concept-options] or a [result][concept-results] for something that is to be expected, such as wrong input by a user.
- Use an exception for a mistake in the program, such as an argument that should never have been passed.

[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-results]: https://exercism.org/tracks/ocaml/concepts/results
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
