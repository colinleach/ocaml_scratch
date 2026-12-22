# Hints

## General

- The functions that work on each type of number are in the modules [`Int`][ref-base-int] and [`Float`][ref-base-float].
- If the compiler expected an `int` and found a `float`, or the reverse, look at the operator as well as the numbers.
- A function that you wrote for an earlier task can be called in a later one.
- The types in the instructions and the `.mli` file say which arguments and results are `int`, and which are `float`.

## 1. Estimate the value after exchange

- Each unit of foreign currency costs the exchange rate, so find how many times the rate fits into the budget.
- Both arguments are `float`, so you need the [`float` operators][ref-ocaml-tour-conversion].

## 2. Calculate the money left after an exchange

- What is left is the difference between what you had and what was taken.

## 3. Calculate the value of the bills

- Every bill has the same value, so this is a single multiplication, this time of `int` values.

## 4. Calculate the number of bills

- The amount is a `float` and the denomination is an `int`, so one of them has to be [converted][ref-base-int-of-float].
- Dividing two `int` values already discards the part of a bill that is left over.

## 5. Calculate the leftover amount

- The leftover is the amount minus the value of the whole bills.
- Your functions from tasks 3 and 4 can find that value, which then has to be [converted][ref-base-float-of-int].
- `%` by itself works only on `int` values, so use the whole bills instead.

## 6. Calculate the value after exchange

- First work out the rate including the fee.
- A percentage is a number of hundredths: be careful not to divide one `int` by another, which would discard the fraction.
- Then your functions from tasks 1, 4 and 3 do the rest, one after another.
- [Local definitions][ref-ocaml-local] can hold the result of each step.

[ref-base-float]: https://ocaml.org/p/base/latest/doc/base/Base/Float/index.html
[ref-base-float-of-int]: https://ocaml.org/p/base/latest/doc/base/Base/Float/index.html#val-of_int
[ref-base-int]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html
[ref-base-int-of-float]: https://ocaml.org/p/base/latest/doc/base/Base/Int/index.html#val-of_float
[ref-ocaml-local]: https://ocaml.org/docs/values-and-functions#local-definitions
[ref-ocaml-tour-conversion]: https://ocaml.org/docs/tour-of-ocaml#type-conversion-and-type-inference
