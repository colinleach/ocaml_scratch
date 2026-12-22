# About

## Comparing integers

These operators compare two `int` values, and give a `bool`:

| Operator | Meaning                  | Example  | Result  |
| -------- | ------------------------ | -------- | ------- |
| `=`      | equal to                 | `3 = 4`  | `false` |
| `<>`     | not equal to             | `3 <> 4` | `true`  |
| `<`      | less than                | `3 < 4`  | `true`  |
| `<=`     | less than or equal to    | `3 <= 4` | `true`  |
| `>`      | greater than             | `3 > 4`  | `false` |
| `>=`     | greater than or equal to | `3 >= 4` | `false` |

`=` has two uses in OCaml.
After `let` and a name, it is part of the definition.
Anywhere else, it is a comparison:

```ocaml
let is_even n = n % 2 = 0
```

```ocaml
is_even 6 (* => true *)
```

Comparisons come after arithmetic and before `&&` and `||`, so this needs no parentheses:

```ocaml
let is_single_digit n = n >= 0 && n <= 9
```

Comparisons cannot be chained: `0 <= n <= 9` is a type error, since `0 <= n` is a `bool`.
There is a function for this kind of test, whose arguments need *labels*, the names that start with `~`:

```ocaml
Int.between 7 ~low:0 ~high:9 (* => true *)
```

### `==` is something else

`==` and `!=` are not for comparing values.
They tell whether two things are stored in the same place in memory, which is rarely what you want.
With `Base`, using them gives an alert, a kind of warning:

```text
Alert deprecated: Base.==
[2016-09] this element comes from the stdlib distributed with OCaml.
Use [phys_equal] instead.
```

If you are used to Python, Java or JavaScript, this is an easy slip, so watch for it.

## Comparing other types

With `Base`, the comparison operators work only on `int`.
Comparing two `float` values with them is a type error, whose message does not mention the operator:

```text
2 | let a = 1.5 < 2.0
            ^^^
Error: The constant 1.5 has type float/2
       but an expression was expected of type int/2
```

Each type has its own comparisons, in its own module.
There are three ways to use those of `Float`:

```ocaml
Float.(1.5 < 2.0) (* => true *)
Float.( < ) 1.5 2.0 (* => true *)
Float.equal 1.5 2.0 (* => false *)
```

The first is the easiest to read.
Inside `Float.( ... )`, every operator is the one from `Float`, so a comparison of two `int` values does not work there.

The second treats the operator as a function, which is what parentheses around an operator mean.
The spaces matter only for operators that contain a `*`, since `(*` starts a comment.

`Bool`, `String` and `Char` have the same operators and functions, as in `Bool.equal`.

OCaml without `Base` has comparison operators that work on almost any type.
They are convenient, but they can fail when the program runs, and they are slow, so `Base` leaves them out.

## `if`

[`if`][ref-manual-conditional] chooses between two expressions:

```ocaml
let describe n = if n < 0 then "negative" else "not negative"
```

```ocaml
describe (-5) (* => "negative" *)
```

The text in quotes is a *string*, the type for text.

The condition has to be a `bool`.
Numbers and other values never count as true or false, so `if n then ...` is an error when `n` is an `int`.

`if` is an expression, so it has a value, which can be used anywhere:

```ocaml
let ticket_price age = 10 - (if age < 18 then 4 else 0)
```

```ocaml
ticket_price 12 (* => 6 *)
```

It does the work of `condition ? a : b` in C, Java and JavaScript.

### Both branches

Both branches must have the same type, since the whole `if` has one type:

```text
2 | let a x = if x then 5 else "a"
                               ^^^
Error: This constant has type string/2 but an expression was expected of type
         int/2
```

An `if` that gives a value needs an `else`.
Without one, there would be no value when the condition is `false`:

```text
2 | let a = if 1 < 2 then 5
                          ^
Error: The constant 5 has type int/2 but an expression was expected of type
         unit/2
       because it is in the result of a conditional with no else branch
```

An `if` with no `else` is useful only for code that has an effect rather than a value, as the [References concept][concept-references] shows.

Only the branch that is chosen is evaluated.

### Several conditions

An `else` can be followed by another `if`:

```ocaml
let size_label length =
  if length < 10 then "small"
  else if length < 100 then "medium"
  else "large"
```

```ocaml
size_label 42 (* => "medium" *)
```

The conditions are tried from the top, and the first one that is `true` decides the result.
So the second condition does not need to say `length >= 10 && length < 100`.

This is not a special form: it is an `if` inside the `else` of another.

### Where a branch ends

Each branch takes in as much arithmetic as it can:

```ocaml
let shipping weight = if weight > 20 then 15 else 5 + weight
```

```ocaml
shipping 30 (* => 15 *)
shipping 10 (* => 15 *)
```

The `+ weight` belongs to the `else` branch only.
To add it in both cases, put the whole `if` in parentheses.

## `if` and `bool`

An `if` that returns `true` or `false` is not needed, since the condition has that value already:

```ocaml
let is_adult age = age >= 18
```

There is no need for `if age >= 18 then true else false`.

## Choosing by value

To choose between many separate values, [`match`][concept-pattern-matching] is often clearer than a chain of `else if`.

[concept-pattern-matching]: https://exercism.org/tracks/ocaml/concepts/pattern-matching
[concept-references]: https://exercism.org/tracks/ocaml/concepts/references
[ref-manual-conditional]: https://ocaml.org/manual/5.5/expr.html#sss:expr-conditional
