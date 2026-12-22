# About

An *exception* interrupts a program when it cannot go on in the normal way.
You have met some already, such as `Failure`, from the `failwith` in the stubs, and `Division_by_zero`.

When a function *raises* an exception, it stops at once, and returns nothing.
So does the function that called it, and the one that called that, until one of them *handles* the exception.
If none does, the program stops with a message:

```text
Fatal error: exception Division_by_zero
```

## Raising an exception

The two simplest ways take a message:

```ocaml
let first_word words =
  match words with
  | [] -> failwith "no words"
  | word :: _ -> word

let letter_grade score =
  if score < 0 then invalid_arg "negative score"
  else if score >= 50 then "pass"
  else "fail"
```

- `failwith` raises the exception `Failure`, with the message.
- `invalid_arg` raises `Invalid_argument`, which means that a function was called with an argument that makes no sense.

`raise` works for any exception:

```ocaml
let halve n = if n % 2 = 0 then n / 2 else raise (Failure "odd")
```

All three can stand where a value of any type is expected, since they never return one.
That is why `letter_grade` can have a string in one branch, and `invalid_arg` in another.

## Exceptions of your own

`exception` defines a new one.
It looks like a constructor of a [variant][concept-variants], and can hold data in the same way:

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

An exception of your own is better than `Failure` if somebody may want to handle it, since it cannot be mistaken for another.

## Handling an exception

`try ... with` calculates a value, and has cases for the exceptions that may come up:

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
Every case has to give a value of the same type.

An exception that matches none of the cases goes on to the caller.
So there is no warning about missing cases, and usually no need for a case with `_`.
Such a case would also hide mistakes that have nothing to do with the one you expect.

### `match` with an exception

A `match` can have cases for values and for exceptions:

```ocaml
let divide_text a b =
  match a / b with
  | quotient -> "The result is " ^ Int.to_string quotient
  | exception Division_by_zero -> "You cannot divide by zero"
```

```ocaml
divide_text 7 2 (* => "The result is 3" *)
divide_text 7 0 (* => "You cannot divide by zero" *)
```

The difference from `try` is that only exceptions from `a / b` are handled, not those from the case that follows.

## Some exceptions of OCaml and `Base`

| Exception                        | Raised by, for example                        |
| -------------------------------- | --------------------------------------------- |
| `Failure`                        | `failwith`, `Int.of_string "x"`               |
| `Invalid_argument`               | `invalid_arg`, `"abc".[5]`                    |
| `Division_by_zero`               | `1 / 0`                                       |
| `Stack_overflow`                 | recursion that never ends                     |
| `Match_failure`                  | a `match` without a case for the value        |
| `Assert_failure`                 | `assert` with a condition that is `false`     |

Division of `float` values does not raise an exception: `Float.(1. / 0.)` is `infinity`.

In `Base`, the functions that raise an exception where another version returns an [option][concept-options] have a name that ends in `_exn`, such as `List.hd_exn`.

## Exception, option or result?

The type of a function does not say which exceptions it can raise.
The caller has to read the documentation, and the compiler does not help.
That is the great advantage of an option or a [result][concept-results].

- Use an option or a result for something that is to be expected, such as wrong input by a user.
- Use an exception for a mistake in the program, such as an argument that should never have been passed.
- Exceptions are also fine inside a function that handles them itself.

`Result.try_with` and `Option.try_with` turn an exception into a value.
They take a function whose parameter is `()`, so that the calculation starts only when they are ready:

```ocaml
Result.try_with (fun () -> 10 / 5) (* => Ok 2 *)
Result.try_with (fun () -> 10 / 0) (* => Error Division_by_zero *)
Option.try_with (fun () -> 10 / 0) (* => None *)
```

The error has the type `exn`, the type of all exceptions.
An exception is a value like any other until it is raised.

`Exn.to_string` gives a text for any exception:

```ocaml
Exn.to_string (Failure "no words") (* => "(Failure \"no words\")" *)
```

## Cleaning up

`Exn.protect` calls a function, and then another one, whether there was an exception or not.
It is used for things that have to be closed or put back, such as a file:

```ocaml
Exn.protect ~f:(fun () -> 10 / 5) ~finally:(fun () -> ()) (* => 2 *)
```

Here there is nothing to clean up, so the second function returns `()`, the value that holds no information.

## Exceptions that go on

An exception ends the function that raised it.
[Effects][concept-effects] are similar, but let the function go on with an answer.

[concept-effects]: https://exercism.org/tracks/ocaml/concepts/effects
[concept-options]: https://exercism.org/tracks/ocaml/concepts/options
[concept-results]: https://exercism.org/tracks/ocaml/concepts/results
[concept-variants]: https://exercism.org/tracks/ocaml/concepts/variants
