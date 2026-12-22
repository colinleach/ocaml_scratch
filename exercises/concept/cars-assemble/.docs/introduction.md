# Introduction

## Conditionals

### Comparing integers

These operators compare two `int` values, and give a `bool`:

- `=` (equal to) and `<>` (not equal to);
- `<` (less than) and `<=` (less than or equal to);
- `>` (greater than) and `>=` (greater than or equal to).

```ocaml
3 = 4 (* => false *)
3 <> 4 (* => true *)
3 <= 4 (* => true *)
```

Use `=`, not `==`, to find out whether two values are equal.

Comparisons can be combined with `&&` and `||`:

```ocaml
let is_single_digit n = n >= 0 && n <= 9
```

```ocaml
is_single_digit 7 (* => true *)
```

### Comparing `float` values

The operators above work only on `int`.
To compare `float` values, put the comparison inside `Float.( ... )`:

```ocaml
Float.(1.5 < 2.0) (* => true *)
```

Without it, there is a type error, which says that an `int` was expected.
You will not need this in the exercise, but later ones use it.

### `if`

`if` chooses between two expressions:

```ocaml
let ticket_price age = if age < 18 then 6 else 10
```

```ocaml
ticket_price 12 (* => 6 *)
ticket_price 40 (* => 10 *)
```

The condition has to be a `bool`.

`if` is itself an expression, with a value.
So there is no `return`, and both branches must have the same type: `6` and `10.5` could not go together, but `6.` and `10.5` could.
The `else` is needed too, because without it there would be no value when the condition is `false`.

For more than two cases, follow `else` with another `if`:

```ocaml
let parking_fee hours =
  if hours = 0 then 0
  else if hours <= 2 then 5
  else if hours <= 8 then 12
  else 20
```

```ocaml
parking_fee 2 (* => 5 *)
parking_fee 9 (* => 20 *)
```

The conditions are tried from the top, and the first one that is `true` decides the result.
